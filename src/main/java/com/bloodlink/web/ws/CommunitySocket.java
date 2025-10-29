package com.bloodlink.web.ws;

import jakarta.websocket.CloseReason;
import jakarta.websocket.OnClose;
import jakarta.websocket.OnError;
import jakarta.websocket.OnMessage;
import jakarta.websocket.OnOpen;
import jakarta.websocket.Session;
import jakarta.websocket.server.ServerEndpoint;
import org.json.JSONObject;

import java.io.IOException;
import java.time.Instant;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

@ServerEndpoint(value = "/ws/community")
public class CommunitySocket {

    private static final Set<Session> SESSIONS = ConcurrentHashMap.newKeySet();
    private static final Map<String, String> NICKS = new ConcurrentHashMap<>();

    private static void send(Session s, JSONObject json) {
        try { if (s.isOpen()) s.getBasicRemote().sendText(json.toString()); }
        catch (IOException ignored) {}
    }
    private static void broadcast(JSONObject json) {
        for (Session s : SESSIONS) send(s, json);
    }
    private static void broadcastOnline() {
        JSONObject payload = new JSONObject();
        payload.put("type", "online");
        payload.put("users", NICKS.values().stream().distinct().sorted().toArray());
        broadcast(payload);
    }

    @OnOpen
    public void onOpen(Session session) {
        SESSIONS.add(session);
        send(session, new JSONObject()
                .put("type","system")
                .put("text","Welcome! Gửi {type:'join', nick:'Tên bạn'} để tham gia."));
    }

    @OnMessage
    public void onMessage(Session session, String message) {
        try {
            JSONObject in = new JSONObject(message);
            String type = in.optString("type", "");

            switch (type) {
                case "join" -> {
                    String nick = in.optString("nick", "").trim();
                    if (nick.isEmpty()) nick = "Guest-" + session.getId().substring(0, 4);
                    NICKS.put(session.getId(), nick);
                    broadcast(new JSONObject().put("type","system").put("text", nick + " đã tham gia phòng."));
                    broadcastOnline();
                }
                case "chat" -> {
                    String from = NICKS.getOrDefault(session.getId(), "Guest");
                    String text = in.optString("text", "").trim();
                    if (text.isEmpty()) return;
                    broadcast(new JSONObject()
                            .put("type","chat")
                            .put("from", from)
                            .put("text", text)
                            .put("ts", Instant.now().getEpochSecond()));
                }
                case "typing" -> {
                    String from = NICKS.getOrDefault(session.getId(), "Guest");
                    boolean value = in.optBoolean("value", true);
                    JSONObject typing = new JSONObject().put("type","typing").put("from",from).put("value",value);
                    for (Session s : SESSIONS) if (s != session) send(s, typing);
                }
                default -> send(session, new JSONObject().put("type","system").put("text","Unknown message type."));
            }
        } catch (Exception ex) {
            send(session, new JSONObject().put("type","system").put("text","Invalid message format."));
        }
    }

    @OnClose
    public void onClose(Session session, CloseReason reason) {
        SESSIONS.remove(session);
        String nick = NICKS.remove(session.getId());
        if (nick != null && !nick.isBlank()) {
            broadcast(new JSONObject().put("type","system").put("text", nick + " đã rời phòng."));
            broadcastOnline();
        }
    }

    @OnError
    public void onError(Session session, Throwable thr) {
        if (session != null) send(session, new JSONObject().put("type","system").put("text","Có lỗi kết nối WebSocket."));
    }
}
