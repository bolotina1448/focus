package ru.fokus.tetrad;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.text.InputType;
import android.util.Base64;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.EOFException;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

final class ScheduleOllama {
    private static final String ENABLED = "scheduleOllamaEnabled";
    private static final String SERVER = "scheduleOllamaServer";
    private static final String MODEL = "scheduleOllamaModel";
    private static final String DEFAULT_MODEL = "qwen3-vl:4b-instruct";
    private static final String INVALID_ADDRESS =
            "Введи локальный IPv4-адрес компьютера, например http://192.168.1.10:11434.";

    private final Context context;
    private final Store store;
    private final boolean local;
    private final String server;
    private final String model;

    ScheduleOllama(Context context, Store store) {
        this.context = context.getApplicationContext();
        this.store = store;
        // Keep the chosen server for the entire import, even if settings change.
        Map<String, ?> settings = store.prefs().getAll();
        local = Boolean.TRUE.equals(settings.get(ENABLED));
        server = (String) settings.get(SERVER);
        String savedModel = (String) settings.get(MODEL);
        model = savedModel == null ? DEFAULT_MODEL : savedModel;
    }

    static boolean ready(Store store) {
        return store.prefs().getBoolean(ENABLED, false) || store.aiReady();
    }

    String complete(String system, List<String[]> messages, List<File> photos, int maxTokens)
            throws AiClient.AiException {
        if (!local) {
            return AiClient.complete(context, store, system, messages, photos, maxTokens);
        }
        return chat(server, model, system, messages, photos, maxTokens);
    }

    static View settingsCard(Activity activity, Store store) {
        SharedPreferences settings = store.prefs();
        LinearLayout card = Ui.card(activity);
        card.addView(Ui.title(activity, "Ollama · фото расписания"));
        card.addView(Ui.text(activity, "Распознавание фото на компьютере в домашней сети. "
                + "Для других функций используется ИИ, выбранный выше.", 14, Ui.MUTED, Ui.BODY));

        Switch enabled = new Switch(activity);
        enabled.setText("Использовать Ollama для расписания");
        enabled.setTextColor(Ui.FG);
        enabled.setChecked(settings.getBoolean(ENABLED, false));
        card.addView(enabled, Ui.matchWrap());

        card.addView(Ui.label(activity, "Адрес компьютера"));
        EditText address = Ui.edit(activity, "http://192.168.1.10:11434", false);
        address.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        address.setSingleLine(true);
        address.setText(settings.getString(SERVER, ""));
        card.addView(address, Ui.matchWrap());

        card.addView(Ui.label(activity, "Модель в Ollama"));
        EditText modelField = Ui.edit(activity, DEFAULT_MODEL, false);
        modelField.setSingleLine(true);
        modelField.setText(settings.getString(MODEL, DEFAULT_MODEL));
        card.addView(modelField, Ui.matchWrap());

        TextView save = Ui.button(activity, "Сохранить настройки Ollama", Ui.PRIMARY, false);
        TextView test = Ui.button(activity, "Проверить Ollama", Ui.SECONDARY, false);
        TextView status = Ui.text(activity, "", 14, Ui.MUTED, Ui.BODY);
        card.addView(save, Ui.matchWrap());
        card.addView(test, Ui.matchWrap());
        card.addView(status, Ui.matchWrap());

        save.setOnClickListener(view -> {
            String server = address.getText().toString().trim();
            boolean useLocal = enabled.isChecked();
            if (useLocal) {
                try {
                    endpoint(server);
                } catch (IllegalArgumentException error) {
                    showStatus(status, error.getMessage(), Ui.RED);
                    return;
                }
            }
            settings.edit().putBoolean(ENABLED, useLocal).putString(SERVER, server)
                    .putString(MODEL, modelName(modelField)).apply();
            showStatus(status, useLocal ? "Ollama выбрана для фото расписания."
                    : "Для фото расписания используется ИИ, выбранный выше.", Ui.OK);
        });

        test.setOnClickListener(view -> {
            String server = address.getText().toString().trim();
            String model = modelName(modelField);
            Ui.setEnabled(test, false);
            showStatus(status, "Проверяю модель на компьютере…", Ui.MUTED);
            new Thread(() -> {
                String message;
                boolean successful;
                try {
                    chat(server, model, null, AiClient.one("Ответь одним словом: готово"), null, 32);
                    message = "Ollama отвечает. Чтобы использовать её для фото, сохрани настройки.";
                    successful = true;
                } catch (AiClient.AiException error) {
                    message = error.getMessage();
                    successful = false;
                }
                final String result = message;
                final boolean ok = successful;
                activity.runOnUiThread(() -> {
                    if (!activity.isDestroyed()) {
                        Ui.setEnabled(test, true);
                        showStatus(status, result, ok ? Ui.OK : Ui.RED);
                    }
                });
            }, "ollama-test").start();
        });
        return card;
    }

    private static String modelName(EditText field) {
        String model = field.getText().toString().trim();
        return model.isEmpty() ? DEFAULT_MODEL : model;
    }

    private static void showStatus(TextView label, String message, int color) {
        label.setTextColor(color);
        label.setText(message);
    }

    private static InetSocketAddress endpoint(String server) {
        try {
            URI uri = URI.create(server == null ? "" : server);
            String host = uri.getHost();
            int port = uri.getPort() == -1 ? 11434 : uri.getPort();
            if (!"http".equalsIgnoreCase(uri.getScheme()) || host == null
                    || !host.matches("[0-9]{1,3}(\\.[0-9]{1,3}){3}")
                    || uri.getRawUserInfo() != null || uri.getRawQuery() != null
                    || uri.getRawFragment() != null || port < 1 || port > 65535
                    || !(uri.getRawPath().isEmpty() || "/".equals(uri.getRawPath()))) {
                throw new IllegalArgumentException(INVALID_ADDRESS);
            }

            String[] parts = host.split("\\.");
            byte[] address = new byte[4];
            for (int i = 0; i < parts.length; i++) {
                int value = Integer.parseInt(parts[i]);
                if (value > 255 || !parts[i].equals(Integer.toString(value))) {
                    throw new IllegalArgumentException(INVALID_ADDRESS);
                }
                address[i] = (byte) value;
            }

            int first = address[0] & 255;
            int second = address[1] & 255;
            if (first == 10 || first == 127 || (first == 172 && second >= 16 && second <= 31)
                    || (first == 192 && second == 168)) {
                return new InetSocketAddress(InetAddress.getByAddress(address), port);
            }
        } catch (IllegalArgumentException | IOException ignored) {
            // Report the same hint for invalid syntax and unsupported hosts.
        }
        throw new IllegalArgumentException(INVALID_ADDRESS);
    }

    private static String chat(String server, String model, String system, List<String[]> messages,
                               List<File> photos, int maxTokens) throws AiClient.AiException {
        InetSocketAddress address;
        try {
            address = endpoint(server);
        } catch (IllegalArgumentException error) {
            throw new AiClient.AiException(error.getMessage());
        }
        try {
            JSONArray conversation = new JSONArray();
            if (system != null && !system.isEmpty()) {
                conversation.put(new JSONObject().put("role", "system").put("content", system));
            }
            for (int i = 0; i < messages.size(); i++) {
                String[] message = messages.get(i);
                JSONObject item = new JSONObject().put("role", message[0]).put("content", message[1]);
                if (i == messages.size() - 1 && photos != null && !photos.isEmpty()) {
                    JSONArray images = new JSONArray();
                    for (File photo : photos) {
                        try (InputStream input = new FileInputStream(photo)) {
                            images.put(Base64.encodeToString(readBytes(input, 16 * 1024 * 1024),
                                    Base64.NO_WRAP));
                        } catch (IOException error) {
                            throw new AiClient.AiException("Не удалось прочитать фото расписания.");
                        }
                    }
                    item.put("images", images);
                }
                conversation.put(item);
            }
            JSONObject options = new JSONObject().put("num_ctx", 8192)
                    .put("num_predict", maxTokens).put("temperature", 0);
            byte[] request = new JSONObject().put("model", model).put("messages", conversation)
                    .put("stream", false).put("options", options).toString().getBytes(StandardCharsets.UTF_8);
            String content = post(address, request).getJSONObject("message").optString("content").trim();
            if (content.isEmpty()) {
                throw new AiClient.AiException("Ollama вернула пустой ответ. Проверь модель.");
            }
            return content;
        } catch (SocketTimeoutException error) {
            throw new AiClient.AiException("Ollama слишком долго отвечает. Попробуй модель меньшего размера.");
        } catch (IOException error) {
            throw new AiClient.AiException("Нет связи с Ollama. Проверь адрес, запуск Ollama и Wi-Fi.");
        } catch (JSONException error) {
            throw new AiClient.AiException("Ollama вернула непонятный ответ. Проверь адрес и версию Ollama.");
        }
    }

    private static JSONObject post(InetSocketAddress address, byte[] body)
            throws IOException, JSONException, AiClient.AiException {
        // Private IPv4 only, with no proxy, credentials, or redirects. Cloud providers still use HTTPS.
        try (Socket socket = new Socket()) {
            socket.connect(address, 5000);
            socket.setSoTimeout(180000);
            OutputStream output = socket.getOutputStream();
            String header = "POST /api/chat HTTP/1.0\r\nHost: " + address.getHostString()
                    + ":" + address.getPort() + "\r\nContent-Type: application/json\r\n"
                    + "Accept: application/json\r\nContent-Length: " + body.length
                    + "\r\nConnection: close\r\n\r\n";
            output.write(header.getBytes(StandardCharsets.US_ASCII));
            output.write(body);
            output.flush();

            InputStream input = new BufferedInputStream(socket.getInputStream());
            String[] status = readLine(input).split(" ", 3);
            if (status.length < 2 || !status[0].startsWith("HTTP/") || !status[1].matches("[0-9]{3}")) {
                throw new IOException("Invalid Ollama response");
            }
            int code = Integer.parseInt(status[1]);
            int headerCount = 0;
            while (!readLine(input).isEmpty()) {
                if (++headerCount > 64) {
                    throw new IOException("Too many Ollama response headers");
                }
            }
            if (code == 404) {
                throw new AiClient.AiException("Модель не найдена. Установи её в Ollama и проверь имя в настройках.");
            }
            if (code != 200) {
                throw new AiClient.AiException("Ollama вернула ошибку HTTP " + code + ". Проверь её журнал на компьютере.");
            }
            return new JSONObject(new String(readBytes(input, 1024 * 1024), StandardCharsets.UTF_8));
        }
    }

    private static String readLine(InputStream input) throws IOException {
        ByteArrayOutputStream line = new ByteArrayOutputStream();
        for (int i = 0; i < 8192; i++) {
            int value = input.read();
            if (value == -1) {
                throw new EOFException("Incomplete Ollama response");
            }
            if (value == '\n') {
                return new String(line.toByteArray(), StandardCharsets.US_ASCII).trim();
            }
            line.write(value);
        }
        throw new IOException("Ollama response header is too long");
    }

    private static byte[] readBytes(InputStream input, int limit) throws IOException {
        ByteArrayOutputStream result = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        int count;
        while ((count = input.read(buffer)) != -1) {
            if (count > limit - result.size()) {
                throw new IOException("Ollama payload is too large");
            }
            result.write(buffer, 0, count);
        }
        return result.toByteArray();
    }
}
