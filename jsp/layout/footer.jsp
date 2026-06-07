<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    <footer class="bg-gray-900 text-gray-300 pt-16 pb-8">
        <div class="container mx-auto px-4">
            <div class="grid grid-cols-1 md:grid-cols-4 gap-8 mb-12">
                <div>
                    <h3 class="text-2xl font-bold text-white mb-6">CHẠM<span class="text-yellow-500">.</span></h3>
                    <p class="text-sm text-gray-400 mb-4">Thương hiệu nội thất cao cấp hàng đầu Việt Nam, mang đến không gian sống hoàn hảo cho gia đình bạn.</p>
                    <div class="flex space-x-4">
                        <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
                <div>
                    <h4 class="text-lg font-bold text-white mb-6">Sản Phẩm</h4>
                    <ul class="space-y-3 text-sm">
                        <li><a href="#" class="hover:text-yellow-500 transition">Sofa</a></li>
                        <li><a href="#" class="hover:text-yellow-500 transition">Bàn ghế ăn</a></li>
                        <li><a href="#" class="hover:text-yellow-500 transition">Giường ngủ</a></li>
                        <li><a href="#" class="hover:text-yellow-500 transition">Đồ trang trí</a></li>
                    </ul>
                </div>
                <div>
                    <h4 class="text-lg font-bold text-white mb-6">Dịch Vụ</h4>
                    <ul class="space-y-3 text-sm">
                        <li><a href="#" class="hover:text-yellow-500 transition">Chính sách giao hàng</a></li>
                        <li><a href="#" class="hover:text-yellow-500 transition">Chính sách bảo hành</a></li>
                        <li><a href="#" class="hover:text-yellow-500 transition">Chính sách đổi trả</a></li>
                        <li><a href="/consultation" class="hover:text-yellow-500 transition">Tư vấn thiết kế</a></li>
                    </ul>
                </div>
                <div>
                    <h4 class="text-lg font-bold text-white mb-6">Liên Hệ</h4>
                    <ul class="space-y-3 text-sm">
                        <li class="flex items-start"><i class="fas fa-map-marker-alt mt-1 mr-3 text-yellow-500"></i> 123 Đường ABC, Quận 1, TP.HCM</li>
                        <li class="flex items-center"><i class="fas fa-phone-alt mr-3 text-yellow-500"></i> 1800 1234 (Miễn phí)</li>
                        <li class="flex items-center"><i class="fas fa-envelope mr-3 text-yellow-500"></i> contact@noithatcham.com</li>
                    </ul>
                </div>
            </div>
            <div class="border-t border-gray-800 pt-8 text-center text-sm text-gray-500">
                <p>&copy; 2026 CHẠM. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <div id="chatbot-container" class="fixed bottom-6 right-6 z-50">

        <button id="chatbot-toggle"
                class="bg-yellow-500 hover:bg-yellow-600 text-white w-14 h-14 rounded-full shadow-lg flex items-center justify-center text-2xl transition-transform hover:scale-110 focus:outline-none">
            <i class="fas fa-comment-dots"></i>
        </button>

        <div id="chatbot-window"
             class="hidden absolute bottom-16 right-0 w-80 bg-white rounded-lg shadow-2xl border border-gray-200 flex flex-col overflow-hidden"
             style="height:420px;">

            <div class="bg-yellow-500 text-white px-4 py-3 flex justify-between items-center">
                <div class="flex items-center gap-2">
                    <i class="fas fa-robot text-xl"></i>
                    <div>
                        <div class="font-bold text-sm">CHẠM Assistant</div>
                        <div class="text-xs opacity-80" id="chat-status">🟢 Trực tuyến</div>
                    </div>
                </div>
                <div class="flex items-center gap-2">
                    <button id="chatbot-clear" title="Cuộc trò chuyện mới"
                            class="text-white hover:text-yellow-200 focus:outline-none text-sm">
                        <i class="fas fa-redo-alt"></i>
                    </button>
                    <button id="chatbot-close" class="text-white hover:text-yellow-200 focus:outline-none">
                        <i class="fas fa-times"></i>
                    </button>
                </div>
            </div>

            <div id="chatbot-messages" class="flex-1 p-3 overflow-y-auto bg-gray-50 flex flex-col gap-2">
                <div class="flex items-start gap-2">
                    <div class="w-7 h-7 rounded-full bg-yellow-500 flex items-center justify-center flex-shrink-0">
                        <i class="fas fa-robot text-white text-xs"></i>
                    </div>
                    <div class="bg-white border border-gray-200 text-gray-800 p-2 rounded-lg rounded-tl-none max-w-[80%] text-sm shadow-sm">
                        Xin chào! 👋 Tôi là trợ lý tư vấn của <strong>CHẠM</strong>.<br>
                        Tôi có thể giúp bạn tìm sản phẩm nội thất phù hợp. Bạn cần tư vấn gì ạ?
                    </div>
                </div>
            </div>

            <div id="typing-indicator" class="px-3 pb-1 hidden">
                <div class="flex items-center gap-2">
                    <div class="w-7 h-7 rounded-full bg-yellow-500 flex items-center justify-center flex-shrink-0">
                        <i class="fas fa-robot text-white text-xs"></i>
                    </div>
                    <div class="bg-white border border-gray-200 p-2 rounded-lg rounded-tl-none shadow-sm flex gap-1 items-center">
                        <span class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay:0ms"></span>
                        <span class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay:150ms"></span>
                        <span class="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style="animation-delay:300ms"></span>
                    </div>
                </div>
            </div>

            <div id="quick-suggestions" class="px-3 pb-2 flex gap-1 flex-wrap">
                <button class="suggestion-btn text-xs bg-yellow-50 border border-yellow-300 text-yellow-700 px-2 py-1 rounded-full hover:bg-yellow-100">
                    Sofa
                </button>
                <button class="suggestion-btn text-xs bg-yellow-50 border border-yellow-300 text-yellow-700 px-2 py-1 rounded-full hover:bg-yellow-100">
                    Giường ngủ
                </button>
                <button class="suggestion-btn text-xs bg-yellow-50 border border-yellow-300 text-yellow-700 px-2 py-1 rounded-full hover:bg-yellow-100">
                    Dưới 5 triệu
                </button>
            </div>

            <div class="p-3 bg-white border-t border-gray-200 flex gap-2">
                <input type="text" id="chatbot-input"
                       placeholder="Nhập tin nhắn..."
                       class="flex-1 border border-gray-300 rounded-full px-4 py-2 text-sm focus:outline-none focus:border-yellow-500">
                <button id="chatbot-send"
                        class="bg-yellow-500 text-white w-10 h-10 rounded-full flex items-center justify-center hover:bg-yellow-600 focus:outline-none transition">
                    <i class="fas fa-paper-plane text-sm"></i>
                </button>
            </div>
        </div>
    </div>

    <script>
    document.addEventListener('DOMContentLoaded', function () {
        const toggleBtn   = document.getElementById('chatbot-toggle');
        const closeBtn    = document.getElementById('chatbot-close');
        const clearBtn    = document.getElementById('chatbot-clear');
        const chatWindow  = document.getElementById('chatbot-window');
        const inputField  = document.getElementById('chatbot-input');
        const sendBtn     = document.getElementById('chatbot-send');
        const messages    = document.getElementById('chatbot-messages');
        const typing      = document.getElementById('typing-indicator');
        const suggestions = document.getElementById('quick-suggestions');

        // ── Mở / đóng cửa sổ chat ────────────────────────────────────
        toggleBtn.addEventListener('click', () => {
            chatWindow.classList.toggle('hidden');
            if (!chatWindow.classList.contains('hidden')) inputField.focus();
        });
        closeBtn.addEventListener('click', () => chatWindow.classList.add('hidden'));

        // ── Gợi ý nhanh ──────────────────────────────────────────────
        document.querySelectorAll('.suggestion-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                inputField.value = btn.textContent.trim();
                sendMessage();
                suggestions.style.display = 'none';
            });
        });

        // ── Làm mới cuộc trò chuyện, xoá session cũ ────────────────
        clearBtn.addEventListener('click', () => {
            sessionStorage.removeItem('chat_session_id');
            messages.innerHTML = '';
            appendBotMsg('Đã bắt đầu cuộc trò chuyện mới. Bạn cần tư vấn nội thất gì ạ? 😊');
            suggestions.style.display = 'flex';
        });

        // ── Gửi tin nhắn đồng bộ API cấu trúc JSON ───────────────────
        async function sendMessage() {
            const text = inputField.value.trim();
            if (!text) return;

            inputField.value = '';
            inputField.disabled = true;
            sendBtn.disabled = true;
            suggestions.style.display = 'none';

            appendUserMsg(text);
            typing.classList.remove('hidden');
            messages.scrollTop = messages.scrollHeight;

            let currentSessionId = sessionStorage.getItem('chat_session_id') || "";

            // Lấy token CSRF trực tiếp từ thẻ meta hoặc biến hệ thống của Spring Security
            const csrfHeader = document.querySelector("meta[name='_csrf_header']")?.getAttribute("content") || "X-CSRF-TOKEN";
            const csrfToken = document.querySelector("meta[name='_csrf']")?.getAttribute("content") || "${_csrf.token}";

            const headers = { 
                'Content-Type': 'application/json'
            };
            
            // Nếu có token thì tự động đính kèm vào header để không bị chặn 403
            if (csrfToken && !csrfToken.startsWith("$")) {
                headers[csrfHeader] = csrfToken;
            }

            try {
                const res = await fetch('${pageContext.request.contextPath}/api/chatbot', {
                    method: 'POST',
                    headers: headers,
                    body: JSON.stringify({ 
                        message: text,
                        sessionId: currentSessionId,
                        senderName: "${sessionScope.user != null ? sessionScope.user.fullName : 'Khách hàng ẩn danh'}"
                    })
                });

                if (!res.ok) {
                    throw new Error("Server responded with status " + res.status);
                }

                const data = await res.json();
                typing.classList.add('hidden');
                
                if(data.sessionId) {
                    sessionStorage.setItem('chat_session_id', data.sessionId);
                }

                appendBotMsg(data.reply || 'Xin lỗi, tôi không thể xử lý thông tin lúc này.');

            } catch (err) {
                typing.classList.add('hidden');
                appendBotMsg('Xin lỗi, đã có lỗi kết nối đến trung tâm AI CHẠM. Vui lòng thử lại sau.');
                console.error("Chatbot Error Detail:", err);
            } finally {
                inputField.disabled = false;
                sendBtn.disabled = false;
                inputField.focus();
            }
        }
        // ── Hiển thị tin nhắn user ────────────────────────────────────
        function appendUserMsg(text) {
            const div = document.createElement('div');
            div.className = 'flex items-end gap-2 flex-row-reverse';
            div.innerHTML =
                '<div class="bg-yellow-500 text-white p-2 rounded-lg rounded-tr-none max-w-[80%] text-sm shadow-sm">' +
                    escapeHtml(text) +
                '</div>';
            messages.appendChild(div);
            messages.scrollTop = messages.scrollHeight;
        }

        // ── Hiển thị tin nhắn bot (Hỗ trợ Markdown) ───────────────────
        function appendBotMsg(text) {
            const div = document.createElement('div');
            div.className = 'flex items-start gap-2';
            div.innerHTML =
                '<div class="w-7 h-7 rounded-full bg-yellow-500 flex items-center justify-center flex-shrink-0">' +
                    '<i class="fas fa-robot text-white text-xs"></i>' +
                '</div>' +
                '<div class="bg-white border border-gray-200 text-gray-800 p-2 rounded-lg rounded-tl-none max-w-[80%] text-sm shadow-sm leading-relaxed">' +
                    formatBotText(text) +
                '</div>';
            messages.appendChild(div);
            messages.scrollTop = messages.scrollHeight;
        }

        // ── Format text thông minh ──────────────────────────────────
        function formatBotText(text) {
            return escapeHtml(text)
                .replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
                .replace(/\*(.*?)\*/g, '<em>$1</em>')
                .replace(/\n/g, '<br>');
        }

        function escapeHtml(text) {
            return text
                .replace(/&/g, '&amp;')
                .replace(/</g, '&lt;')
                .replace(/>/g, '&gt;');
        }

        // ── Gửi khi Enter ────────────────────────────────────────────
        sendBtn.addEventListener('click', sendMessage);
        inputField.addEventListener('keypress', e => {
            if (e.key === 'Enter' && !e.shiftKey) sendMessage();
        });
    });
    </script>
</body>
</html>