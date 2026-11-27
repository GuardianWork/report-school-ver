#import "../template.typ": *
// @source ../main.typ
#pagebreak(weak: true)  // sang trang mới

// = Tổng quan

// == Giới thiệu đề tài

// === Bối cảnh và ý tưởng thực hiện
// Thị trường lao động trực tuyến giúp ứng viên tiếp cận nhiều cơ hội việc làm hơn, nhưng cũng làm tăng nguy cơ ứng viên phải tự đánh giá các điều khoản tuyển dụng phức tạp trong thời gian ngắn. Đối với nhóm sinh viên mới tốt nghiệp và người lao động trẻ, các nội dung như thử việc, thời giờ làm việc, tiền lương, bảo hiểm, cam kết đào tạo, giữ giấy tờ cá nhân hoặc điều kiện chấm dứt hợp đồng thường khó được kiểm chứng nếu chỉ đọc bản mô tả công việc (JD) theo cách thủ công. Khi JD thiếu minh bạch hoặc chứa điều khoản có dấu hiệu không phù hợp với pháp luật lao động, ứng viên có thể đưa ra quyết định bất lợi trước khi hiểu rõ quyền và nghĩa vụ của mình.

// Từ thực tế đó, đề tài hướng đến xây dựng một nền tảng kết nối việc làm có khả năng hỗ trợ nhận diện rủi ro pháp lý trong thông tin tuyển dụng. Hệ thống không thay thế hoạt động tư vấn pháp luật chuyên nghiệp, mà đóng vai trò như một công cụ cảnh báo sớm: phân tích nội dung JD, đánh dấu các đoạn có nguy cơ, truy xuất căn cứ pháp luật liên quan và gợi ý cách diễn đạt rõ ràng hơn cho nhà tuyển dụng. Cách tiếp cận này kết hợp xử lý ngôn ngữ tự nhiên, mô hình ngôn ngữ lớn, truy xuất thông tin pháp lý và cơ sở tri thức pháp luật.

// === Mục tiêu và nhiệm vụ chính của hệ thống
// Mục tiêu tổng quát của đề tài là xây dựng một hệ thống hỗ trợ cả ứng viên và nhà tuyển dụng trong việc rà soát thông tin tuyển dụng, theo hướng minh bạch, có căn cứ và dễ sử dụng. Để đạt được mục tiêu đó, hệ thống được giao một chuỗi nhiệm vụ chính, gắn kết với nhau thành một quy trình khép kín từ phát hiện rủi ro cho tới hỗ trợ người dùng xử lý rủi ro đó.

// Nhiệm vụ đầu tiên và cũng là điểm khởi đầu của quy trình là phân tích nội dung bản mô tả công việc (JD) nhằm phát hiện những đoạn có dấu hiệu rủi ro pháp lý. Ngay sau khi phát hiện, hệ thống thực hiện nhiệm vụ đánh dấu vị trí rủi ro trực tiếp trên văn bản, giúp người dùng nhận biết cụ thể điều khoản nào cần chú ý thay vì chỉ nhận một cảnh báo chung chung. Tiếp đó, với mỗi rủi ro được đánh dấu, hệ thống truy xuất các căn cứ pháp luật lao động có liên quan để làm cơ sở giải thích, bảo đảm mọi cảnh báo đều gắn với quy định cụ thể. Trên nền các căn cứ này, hệ thống còn đảm nhận nhiệm vụ gợi ý chỉnh sửa nội dung tuyển dụng theo hướng rõ ràng hơn, hạn chế cách diễn đạt mơ hồ và bám sát quy định pháp luật. Cuối cùng, để hỗ trợ người dùng tra cứu sâu hơn khi cần, hệ thống cung cấp một trợ lý hỏi đáp pháp luật lao động, trong đó câu trả lời được sinh ra dựa trên nguồn tri thức đã được truy xuất chứ không phải suy đoán tự do.

// Cần lưu ý rằng trong phạm vi nghiên cứu ban đầu, báo cáo chưa bao quát toàn bộ các nhiệm vụ trên ở mức triển khai hoàn chỉnh, mà tập trung trước hết vào nền tảng học thuật và dữ liệu cho phân hệ AI rà soát JD. Theo đó, hai nội dung được đặt làm trọng tâm gồm việc xây dựng định hướng cho tập dữ liệu JD, và việc tổng quan các hướng tiếp cận liên quan như xử lý ngôn ngữ tự nhiên pháp lý, truy xuất văn bản pháp lý, sinh tăng cường bằng truy xuất, cùng với tinh chỉnh hoặc xếp hạng lại mô hình trong miền pháp lý tiếng Việt.

// === Phạm vi nghiên cứu
// Về mặt nội dung, đề tài tập trung vào thông tin tuyển dụng và các rủi ro liên quan đến pháp luật lao động Việt Nam, mà trước hết là Bộ luật Lao động số 45/2019/QH14 @quocHoi2019bll. Trong khối thông tin đó, đề tài ưu tiên một số nhóm vấn đề thường phát sinh tranh chấp, bao gồm tiền lương, thử việc, thời giờ làm việc, bảo hiểm, cam kết giữ giấy tờ, yêu cầu đặt cọc, điều kiện chấm dứt hợp đồng và các biểu hiện phân biệt đối xử trong tuyển dụng; đây là những nhóm nội dung dễ chứa điều khoản bất lợi hoặc chưa phù hợp quy định, nên được chọn làm trọng tâm rà soát.

// Về mặt kỹ thuật, phạm vi nghiên cứu được giới hạn ở ba nội dung có quan hệ nối tiếp nhau. Trước hết, đề tài nghiên cứu các phương pháp xử lý ngôn ngữ tự nhiên cho miền pháp lý (Legal NLP), đặc biệt là hai bài toán truy xuất văn bản luật và hỏi đáp pháp lý, vốn là cơ sở cho việc tìm và diễn giải căn cứ. Trên nền đó, đề tài xác định cấu trúc của tập dữ liệu JD phục vụ trực tiếp cho các bài toán phát hiện rủi ro, tô sáng đoạn vi phạm, liên kết căn cứ luật và sinh gợi ý chỉnh sửa. Cuối cùng, đề tài phân tích và đánh giá quy trình xử lý năm tầng, gồm sinh ứng viên (Generate), neo vào căn cứ (Ground), kiểm chứng (Verify), kiểm tra cuối (Audit) và sinh hướng dẫn có căn cứ (Guidance), thông qua các chỉ số được đo ở nhiều cấp độ khác nhau như cấp đoạn văn bản, căn cứ pháp luật, quan hệ suy ra, kết luận và chất lượng gợi ý.


// === Phương pháp nghiên cứu
// Phương pháp nghiên cứu được thực hiện theo hướng kết hợp nghiên cứu tài liệu và thiết kế thực nghiệm dữ liệu. Trước hết, nhóm khảo sát các công trình liên quan đến Legal NLP, đặc biệt là ALQAC 2025, COLIEE 2023 và các nghiên cứu về Retrieval-Augmented Generation (RAG) trong lĩnh vực pháp lý. Các công trình này được dùng để rút ra kinh nghiệm về xây dựng kho dữ liêu pháp lý (corpus), truy xuất điều luật liên quan, tinh chỉnh mô hình tiếng Việt, xếp hạng lại các văn bản ứng viên (reranking) và giảm hiện tượng mô hình tự tạo thông tin không có căn cứ (hallucination) khi sinh câu trả lời pháp lý.

// Từ phần tổng quan tài liệu, báo cáo xác định các thành phần dữ liệu cần thiết cho bài toán rà soát JD. Thay vì chỉ thu thập văn bản JD thô, tập dữ liệu cần có nhãn phục vụ học máy và đánh giá: loại rủi ro, đoạn văn bản cần highlight, căn cứ pháp luật liên quan, mức độ nghiêm trọng và gợi ý chỉnh sửa. Nhờ đó, tập dữ liệu có thể hỗ trợ cả bài toán phân loại, trích xuất đoạn rủi ro, truy xuất căn cứ luật và sinh khuyến nghị.

// == Cơ sở lý thuyết và công nghệ sử dụng

// === Cơ sở lý thuyết
// Đề tài được xây dựng trên một số nền tảng lý thuyết có quan hệ chặt chẽ với nhau, đi từ việc xử lý văn bản pháp luật cho tới việc sinh và đánh giá kết quả có căn cứ.

// Nền tảng đầu tiên là xử lý ngôn ngữ tự nhiên trong miền pháp lý (Legal NLP), được hiểu là tập hợp các kỹ thuật giúp máy tính xử lý văn bản pháp luật và văn bản tuyển dụng có yếu tố pháp lý. Khác với xử lý ngôn ngữ thông thường, khó khăn ở đây không chỉ nằm ở bản thân ngôn ngữ tự nhiên, mà còn ở tính chính xác của căn cứ luật, ở sự phụ thuộc vào ngữ cảnh và ở yêu cầu tránh đưa ra kết luận pháp lý khi không có chứng cứ.

// Trên nền đó, truy xuất thông tin pháp lý (Legal Information Retrieval) là bước tìm các điều, khoản, điểm hoặc văn bản có liên quan đến một truy vấn. Đối với hệ thống rà soát JD, truy vấn có thể là một đoạn mô tả công việc bị nghi ngờ có rủi ro, chẳng hạn yêu cầu ứng viên nộp bằng gốc hoặc cam kết làm việc trong một thời hạn bất thường; khi đó kết quả truy xuất chính là các căn cứ pháp luật giúp hệ thống giải thích vì sao đoạn văn bản ấy cần được cảnh báo. Gắn liền với truy xuất là hỏi đáp pháp lý (Legal Question Answering), tức bài toán trả về câu trả lời trực tiếp cho một câu hỏi pháp luật dựa trên các văn bản luật liên quan, thay vì chỉ trả về danh sách tài liệu; trong đề tài, đây là cơ sở cho chức năng trợ lý tra cứu luật lao động.

// Về phía sinh nội dung, mô hình ngôn ngữ lớn (Large Language Model – LLM) là các mô hình học sâu được huấn luyện trên khối lượng văn bản rất lớn, có khả năng hiểu và tạo ra ngôn ngữ tự nhiên; trong hệ thống, LLM đảm nhận việc diễn giải cảnh báo và sinh gợi ý chỉnh sửa. Tuy nhiên, nếu để mô hình tự trả lời hoàn toàn dựa trên tri thức đã học thì rất dễ phát sinh thông tin thiếu căn cứ, vì vậy đề tài dựa vào sinh tăng cường bằng truy xuất (Retrieval-Augmented Generation – RAG) — hướng tiếp cận kết hợp mô hình sinh ngôn ngữ với cơ chế truy xuất tài liệu. Cụ thể, thay vì trả lời ngay, hệ thống trước hết truy xuất các văn bản luật liên quan rồi dùng chính các đoạn đó làm ngữ cảnh để sinh câu trả lời hoặc gợi ý; nhờ vậy, trong lĩnh vực pháp lý, RAG đóng vai trò then chốt trong việc giảm khả năng mô hình bịa ra căn cứ luật hay diễn giải vượt quá dữ liệu đã có.

// Cuối cùng, để lượng hóa hiệu quả của khâu phát hiện rủi ro, đề tài sử dụng bộ chỉ số đánh giá quen thuộc gồm độ chính xác (Precision), độ bao phủ (Recall) và điểm F1 (F1-score). Trong đó, độ chính xác cho biết trong số các cảnh báo hệ thống đưa ra thì có bao nhiêu phần là đúng, độ bao phủ cho biết hệ thống bắt được bao nhiêu phần trong tổng số rủi ro thực sự tồn tại, còn điểm F1 là trung bình điều hòa của hai chỉ số này, dùng để phản ánh sự cân bằng chung giữa việc cảnh báo đúng và việc không bỏ sót.

// === Công nghệ sử dụng
// Để hiện thực hóa các cơ sở lý thuyết trên, đề tài dự kiến sử dụng một số công nghệ, mỗi công nghệ đảm nhận một vai trò riêng trong toàn bộ quy trình.

// Trước hết, Python được dùng làm ngôn ngữ nền cho xử lý dữ liệu, xây dựng quy trình xử lý ngôn ngữ tự nhiên và thử nghiệm mô hình; đây là lựa chọn phổ biến nhờ hệ sinh thái thư viện phong phú cho học máy và xử lý văn bản. Ở khâu sinh nội dung, hệ thống dùng mô hình ngôn ngữ lớn (LLM) cho ba nhiệm vụ nối tiếp nhau là sinh danh sách ứng viên (Generate), kiểm chứng mức độ phù hợp của căn cứ (Verify) và sinh hướng dẫn cho người dùng (Guidance Generator).

// Về lưu trữ và truy xuất tri thức, đề tài sử dụng Neo4j một hệ quản trị cơ sở dữ liệu đồ thị, để lưu đồ thị tri thức pháp luật cùng một chỉ mục toàn văn mang tên legal_chunk_text, phục vụ việc truy xuất nhanh các điều luật ứng viên. Để tổ chức tri thức trong đồ thị đó một cách chặt chẽ, hệ thống áp dụng mô hình FRBR và bộ từ vựng Akoma Ntoso, trong đó FRBR giúp quản lý phiên bản và trạng thái hiệu lực của văn bản, còn Akoma Ntoso cung cấp cách mô tả cây cấu trúc phân cấp của văn bản luật theo chuẩn ngữ nghĩa.

// Liên kết hai mảng lưu trữ và sinh nội dung là GraphRAG, một biến thể của RAG dùng để kết hợp việc truy xuất trên đồ thị tri thức với mô hình ngôn ngữ, nhờ đó câu trả lời không chỉ dựa trên văn bản rời rạc mà còn tận dụng được các quan hệ có cấu trúc giữa luật, chương, mục, điều, khoản và điểm. Sau cùng, toàn bộ kết quả phân tích JD được tích hợp vào phần backend và frontend của nền tảng kết nối việc làm, để đưa các cảnh báo, căn cứ và gợi ý đến trực tiếp giao diện của ứng viên và nhà tuyển dụng.

// == Khảo sát tài liệu liên quan

// === Bài toán xử lý ngôn ngữ tự nhiên pháp  và truy xuất căn cứ pháp luật
// Các nghiên cứu gần đây cho thấy xử lý ngôn ngữ tự nhiên trong miền pháp lý thường tập trung vào hai nhóm bài toán chính: truy xuất văn bản pháp lý và hỏi đáp pháp lý. ALQAC 2024 định nghĩa tác vụ truy xuất văn bản pháp lý là tìm các điều luật phù hợp với một câu hỏi đầu vào trong một kho dữ liệu pháp luật, còn tác vụ hỏi đáp pháp lý yêu cầu hệ thống tạo câu trả lời dựa trên một hoặc nhiều văn bản pháp luật liên quan @mai2024nowj. COLIEE 2023 cũng tổ chức các tác vụ tương tự trên án lệ và luật thành văn, bao gồm truy xuất vụ án, xác định quan hệ suy ra (entailment), truy xuất điều luật và trả lời đúng/sai dựa trên luật @goebel2023coliee.

// Điểm chung của các cuộc thi này là hệ thống không thể chỉ trả lời theo cảm tính ngôn ngữ. Kết quả cần gắn với tài liệu pháp lý cụ thể, có thể đánh giá bằng các nhãn chuẩn (ground truth) và các chỉ số định lượng. Điều này rất phù hợp với bài toán rà soát JD trong đề tài: khi một đoạn JD bị đánh dấu là có rủi ro, hệ thống cần chỉ ra đoạn nào có vấn đề, loại rủi ro là gì và căn cứ pháp luật nào được dùng để giải thích cảnh báo đó.

// Từ góc nhìn tập dữ , ALQAC và COLIEE cho thấy dữ liệu pháp lý nên được tổ chức thành các cặp hoặc bộ nhiều thành phần, ví dụ câu hỏi - điều luật liên quan, truy vấn - tài liệu liên quan, hoặc mệnh đề và nhãn quan hệ suy ra.

// Với bài toán JD, cấu trúc tương tự có thể được chuyển thành JD - đoạn rủi ro - căn cứ luật - nhãn rủi ro - gợi ý chỉnh sửa. Đây là nền tảng để đánh giá mô hình theo hướng có giám sát thay vì chỉ kiểm thử thủ công.

// === Các hướng truy xuất văn bản pháp lý
// Một hướng tiếp cận phổ biến trong truy xuất thông tin pháp  là kết hợp mô hình truy xuất từ vựng với mô hình ngữ nghĩa. Trong ALQAC 2024, đội NOWJ sử dụng các mô hình từ vựng như BM25 và QLD để truy xuất nhanh các điều luật ứng viên, sau đó dùng các mô hình ngôn ngữ như mBERT, sBERT và ViMonoT5 để tính điểm ngữ nghĩa hoặc reranking @mai2024nowj. Cách làm này tận dụng ưu điểm của từng nhóm mô hình: BM25/QLD hiệu quả khi truy vấn và văn bản có trùng thuật ngữ pháp lý, còn mô hình transformer hỗ trợ tốt hơn khi cách diễn đạt khác nhau nhưng nghĩa tương đồng.

// BM25 là baseline quan trọng vì đơn giản, dễ triển khai và thường đạt recall tốt khi corpus có thuật ngữ chuyên ngành. Trong bài toán JD, các từ khóa như "thử việc", "giữ bằng", "đặt cọc", "lương gross", "bảo hiểm", "tăng ca" hoặc "cam kết làm việc" có thể giúp truy xuất nhanh các căn cứ luật liên quan. Tuy nhiên, chỉ dựa trên trùng khớp từ khóa sẽ không đủ, vì JD thực tế có thể dùng cách diễn đạt gián tiếp, ví dụ "ứng viên để lại giấy tờ đảm bảo" thay vì nói rõ "giữ giấy tờ gốc".

// Vì vậy, các mô hình hiểu ngữ nghĩa và xếp hạng lại giữ vai trò quan trọng khi cần chọn căn cứ phù hợp hơn. ALQAC 2024 tinh chỉnh mBERT trên dữ liệu pháp lý tiếng Việt để đánh giá khả năng một điều luật liên quan đến truy vấn. Nghiên cứu này cũng sử dụng ViMonoT5 theo hướng monoT5, trong đó mô hình sinh xác suất token đúng/sai để biểu diễn mức độ liên quan của cặp truy vấn - điều luật @mai2024nowj. Đối với bài toán rà soát JD, hướng này gợi ý rằng tập dữ liệu không chỉ cần nhãn phân loại rủi ro, mà còn nên có cặp đoạn JD - căn cứ luật để huấn luyện hoặc đánh giá mô hình reranking.

// COLIEE 2023 tiếp tục củng cố xu hướng kết hợp nhiều nguồn điểm truy xuất. Các đội tham gia sử dụng BM25, BERT, monoT5, Longformer, học xếp hạng (learning-to-rank) và các bước tiền xử lý/hậu xử lý để cải thiện kết quả @goebel2023coliee. Điều này cho thấy bài toán pháp lý thường không có một mô hình đơn lẻ giải quyết tốt toàn bộ quy trình. 

// Với đề tài này, một pipeline hợp lý có thể bắt đầu bằng BM25/QLD để lấy top-k căn cứ luật, sau đó dùng mô hình ngữ nghĩa để rerank, cuối cùng chỉ truyền các căn cứ có điểm cao vào bước giải thích hoặc sinh gợi ý.

// === Ứng dụng mô hình RAG trong quy trình giải đáp pháp lý
// Mô hình ngôn ngữ lớn có khả năng tạo câu trả lời tự nhiên. Tuy nhiên, trong lĩnh vực pháp lý, một câu trả lời thuyết phục về ngôn ngữ vẫn có thể sai nếu không dựa trên nguồn luật chính xác.

// Nghiên cứu về sinh tăng cường bằng truy xuất trong trí tuệ nhân tạo pháp lý (Legal AI) chỉ ra rằng hiện tượng mô hình tự tạo thông tin không có căn cứ (hallucination) là rủi ro nghiêm trọng. Mô hình có thể bịa thông tin, dẫn sai căn cứ hoặc diễn giải luật không có nền tảng @gupta2026rag.

// Để giảm rủi ro này, RAG đưa bước truy xuất tài liệu lên trước bước sinh câu trả lời. Nhờ đó, mô hình được yêu cầu sử dụng ngữ cảnh từ các văn bản pháp lý đã được chọn.

// Trong nghiên cứu về giảm hiện tượng này bằng RAG, hệ thống xây dựng cơ sở dữ liệu vector từ các văn bản pháp lý. Tài liệu được chia thành các đoạn con (chunk), các đoạn này được chuyển thành biểu diễn nhúng (embedding) và lưu trong cơ sở dữ liệu vector.

// Khi có truy vấn, hệ thống truy xuất các đoạn liên quan trước khi sinh câu trả lời @gupta2026rag. Kết quả thực nghiệm cho thấy việc lựa chọn tổ hợp mô hình nhúng (embedding model) và mô hình ngôn ngữ lớn ảnh hưởng trực tiếp đến chất lượng câu trả lời.

// Hàm ý đối với đề tài là hệ thống rà soát JD cần tách rõ hai nhiệm vụ: truy xuất căn cứ luật và sinh diễn giải hoặc gợi ý. Nếu truy xuất sai, phần sinh câu trả lời rất dễ tạo ra cảnh báo hoặc khuyến nghị không đáng tin cậy.

// Trong ALQAC 2024, tác vụ hỏi đáp pháp lý sử dụng các mô hình ngôn ngữ lớn như GPT, Gemini và LLaMA với nhiều mẫu lời nhắc (prompt). Sau đó, hệ thống hậu xử lý và kết hợp kết quả (ensemble) cho các dạng câu hỏi đúng hoặc sai, trắc nghiệm và câu hỏi trả lời ngắn @mai2024nowj.

// Cách làm này cho thấy việc thiết kế lời nhắc (prompt engineering) có thể cải thiện kết quả. Tuy nhiên, hệ thống vẫn cần kiểm soát đầu ra, đặc biệt khi câu trả lời phải ngắn, đúng định dạng hoặc dựa trên một căn cứ cụ thể.

// Đối với bài toán JD, lời nhắc dùng để sinh gợi ý chỉnh sửa nên yêu cầu mô hình chỉ sử dụng căn cứ luật được cung cấp. Mô hình không nên tự bổ sung điều luật nằm ngoài ngữ cảnh truy xuất.

// RAG cũng phù hợp với kiến trúc GraphRAG của đề tài. Khi văn bản pháp luật được biểu diễn dưới dạng đồ thị tri thức, hệ thống có thể truy xuất không chỉ theo đoạn văn bản, mà còn theo quan hệ giữa luật, chương, mục, điều, khoản, điểm và chủ đề pháp lý.

// Điều này giúp bước giải thích rủi ro trong JD có thêm cấu trúc. Ví dụ, hệ thống có thể liên kết đoạn JD bị cảnh báo với nhóm rủi ro "thử việc" và các điều khoản liên quan trong Bộ luật Lao động.


// //

// ===  Điều chỉnh mô hình theo miền pháp lý tiếng Việt

// Một khó khăn quan trọng của xử lý ngôn ngữ tự nhiên pháp lý tiếng Việt là dữ liệu gán nhãn thường ít hơn tiếng Anh. Trong khi đó, văn bản pháp luật lại có cấu trúc và thuật ngữ đặc thù. ALQAC 2024 xử lý vấn đề này bằng cách làm giàu dữ liệu từ các trang  pháp luật, chuẩn hóa dữ liệu, trích xuất điều luật bằng biểu thức chính quy và tinh chỉnh mô hình trên kho dữ liệu pháp lý tiếng Việt @mai2024nowj. Dữ liệu bổ sung giúp mô hình học tốt hơn quan hệ giữa câu hỏi và điều luật, đồng thời cải thiện khả năng biểu diễn ngữ nghĩa trong miền pháp lý.

// Đối với đề tài, hướng này có hai hàm ý. Thứ nhất, tập dữ liệu JD nên được xây dựng theo cách có thể mở rộng dần, bắt đầu từ số lượng nhỏ nhưng có nhãn chất lượng cao, sau đó bổ sung dữ liệu từ các nguồn tuyển dụng khác nhau. Thứ hai, cần chuẩn hóa lược đồ nhãn (annotation ) ngay từ đầu để tránh việc mỗi người gán nhãn theo một cách khác nhau. Một mẫu dữ liệu nên lưu tối thiểu: nội dung JD, đoạn rủi ro, loại rủi ro, căn cứ luật, nhãn đúng/sai cho cảnh báo, gợi ý chỉnh sửa và ghi chú của người gán nhãn.

// Xếp hạng lại đặc biệt hữu ích khi hệ thống cần chọn đúng căn cứ luật trong số nhiều điều luật ứng viên. Trong ALQAC 2024, mô hình BM25 đạt độ bao phủ rất cao khi lấy số lượng ứng viên lớn, nhưng cần các mô hình phía sau để cải thiện độ chính xác và chọn đúng điều luật cuối cùng @mai2024nowj. 
// // Với JD, nếu hệ thống cảnh báo một rủi ro về thử việc, top-k truy xuất có thể chứa nhiều điều khoản liên quan đến hợp đồng, lương, thời giờ làm việc hoặc quyền nghĩa vụ chung. Reranker giúp xếp căn cứ sát nhất lên đầu, từ đó làm cho phần giải thích và gợi ý chỉnh sửa đáng tin cậy hơn.
// Với đề tài, nhận định này là cơ sở cho hướng mở rộng bằng mô hình xếp hạng lại. Nó không mô tả thành phần đang chạy trong đường cơ sở rà soát JD hiện tại.

// === Định hướng xây dựng tập dữ liệu JD
// Từ các tài liệu trên, phân hệ rà soát JD nên được triển khai theo hướng lấy dữ liệu làm trung tâm. Tổng quan tài liệu không chỉ phục vụ phần lý thuyết, mà còn dẫn tới thiết kế dữ liệu và đường cơ sở (baseline) đánh giá cho bài toán phát hiện rủi ro pháp lý trong JD.

// Tập dữ liệu JD nên có bốn lớp thông tin. Lớp thứ nhất là văn bản gốc của JD, bao gồm tiêu đề, mô tả công việc, yêu cầu ứng viên, quyền lợi, lương thưởng, thời gian làm việc và các điều kiện khác. Lớp thứ hai là chú giải rủi ro (risk annotation), gồm đoạn văn bị đánh dấu, loại rủi ro và mức độ nghiêm trọng. Lớp thứ ba là thông tin neo pháp lý (legal grounding), gồm văn bản luật, điều, khoản, điểm hoặc đoạn luật liên quan. Lớp thứ tư là dữ liệu sinh khuyến nghị, gồm gợi ý chỉnh sửa và giải thích ngắn gọn cho ứng viên hoặc nhà tuyển dụng.

// // Về baseline, hệ thống có thể bắt đầu bằng ba mức. Mức đầu tiên là truy xuất từ khóa bằng BM25/QLD để lấy căn cứ luật ứng viên. Mức thứ hai là reranking bằng mô hình transformer tiếng Việt hoặc đa ngôn ngữ để chọn căn cứ phù hợp hơn. Mức thứ ba là sinh giải thích/gợi ý bằng LLM trong mô hình RAG, trong đó prompt chỉ được dùng các căn cứ đã truy xuất. Các chỉ số đánh giá ban đầu gồm Precision, Recall và F1 cho bài toán phát hiện rủi ro; accuracy hoặc MRR cho truy xuất căn cứ; và đánh giá thủ công có rubric cho chất lượng gợi ý chỉnh sửa.

// Nguyên tắc quan trọng nhất là không để mô hình sinh kết luận pháp lý khi không có căn cứ truy xuất. Nếu một đoạn JD có vẻ đáng ngờ nhưng hệ thống không tìm được căn cứ đủ mạnh, đầu ra nên được đánh dấu là "cần kiểm tra thêm" thay vì khẳng định vi phạm. Nguyên tắc này phù hợp với mục tiêu của đề tài: hỗ trợ nhận diện rủi ro pháp lý và tra cứu căn cứ pháp luật lao động, không thay thế tư vấn pháp luật chuyên nghiệp.

// === Mô hình biên mục FRBR
// Mô hình biên mục (FRBR) là mô hình biểu diễn quan hệ thực thể được phát triển vào năm
// 1998 bởi IFLA (International Federation of Library Associations and Institutions) bao
// gồm 4 thành phần chính là Work, Expression, Manifestation và Item. Mô
// hình đề ra cách triển khai các văn bản theo hướng phẳng, tức là quản lý theo mỗi bản ghi
// độc lập dưới dạng vật lý như một cuốn sách (@fig_frbr).

// - Work: Biểu diễn cho một chủ thể cố định, mang tính ý niệm và trừu tượng

// - Expression: Là thành phần làm rõ nội dung cho Work, biểu diễn dưới dạng các phiên
// bản của Work. Các phiên bản này có thể thay đổi và cập nhật theo không gian hoặc
// thời gian.
// - Manifestation: Là sản phẩm vật lý cụ thể, đóng vai trò chứa đựng nội dung của Expression vào một định dạng vật lý hoặc điện tử nhất định.
// - Item: Là một bản sao cụ thể, tức là một hiện vật đơn lẻ duy nhất tồn tại trong thực tế hệ thống.

// Bốn thành phần này không đứng độc lập mà được gắn kết với nhau bởi một chuỗi quan hệ có hướng, đi từ mức trừu tượng nhất xuống tới hiện vật cụ thể nhất, như thể hiện ở @fig_frbr. Trong sơ đồ, một đường kẻ ngang chia mô hình thành hai mức, với mức ý niệm (Conceptual Level) chứa Work cùng Expression và mức vật lý (Physical Level) chứa Manifestation cùng Item; ba quan hệ chính lần lượt bắc cầu qua các thành phần này. Trước hết, quan hệ "is realized through" (được hiện thực hóa thông qua) nối Work tới Expression và nằm trọn trong mức ý niệm, thể hiện việc một chủ thể trừu tượng, cố định là Work được làm rõ nội dung thông qua các Expression; bởi Work chỉ mang tính ý niệm nên tự nó không đọc được trực tiếp mà phải được hiện thực hóa thành những phiên bản nội dung cụ thể. Tiếp đó, quan hệ "is embodied in" (được thể hiện trong) nối Expression tới Manifestation, và đây chính là quan hệ bắc cầu vượt qua ranh giới giữa mức ý niệm và mức vật lý, bởi một Expression vốn là nội dung thuần túy chỉ có thể tồn tại và lưu hành khi được đóng gói vào một sản phẩm vật lý cụ thể với định dạng vật lý hoặc điện tử nhất định. Sau cùng, quan hệ "is exemplified by" (được minh họa bằng) nối Manifestation tới Item và nằm trọn trong mức vật lý, mô tả việc một Manifestation vốn là khuôn mẫu chung của một định dạng được cụ thể hóa thành từng bản sao đơn lẻ, duy nhất, thực sự tồn tại trong hệ thống. Như vậy, ba quan hệ nối tiếp nhau tạo thành một mạch phân cấp thống nhất, trong đó Work được hiện thực hóa thông qua Expression, Expression được thể hiện trong Manifestation, còn Manifestation được minh họa bằng Item, phản ánh đúng hướng đi từ cái trừu tượng ở phía trên xuống cái cụ thể, mang tính vật lý ở phía dưới.

// #figure(
//   image("../images/frbr_model.png", width: 100%),
//   caption: [
//     FRBR tổng quát @de2006adaptation
//   ],
// )<fig_frbr>


// Trong bối cảnh xây dựng đồ thị tri thức pháp lý, FRBR không chỉ dừng lại ở ngành thư
// viện. Dựa trên nghiên cứu về việc điều chỉnh mô hình FRBR để áp dụng cho các chuẩn
// mực pháp lý (Legal Norms) của J. A. de Oliveira Lima @de2006adaptation, cấu trúc phân tầng WEMI tỏ ra
// đặc biệt phù hợp để quản lý vòng đời phức tạp của pháp luật. Thay vì coi một văn bản
// luật là một tài liệu phẳng, việc ứng dụng FRBR giúp hệ thống nhận thức được:

// - Work đại diện cho đạo luật gốc (Ví dụ: “Bộ luật Lao động”).

// - Expression đại diện cho các trạng thái hiệu lực của luật đó tại những thời điểm khác
// nhau (Ví dụ: “Bộ luật Lao động sửa đổi, bổ sung năm 2019” hay “Bản tiếng Anh của
// Bộ luật Lao động”).

// === Tiêu chuẩn Akoma Ntoso

// Akoma Ntoso (Architecture for Knowledge Application to Nationally Owned Information Systems on Territorially Organized Network Context) là một tiêu chuẩn quốc tế mã nguồn mở dựa trên định dạng XML, dùng để mô hình hóa và cấu trúc hóa các tài liệu pháp lý, nghị trường và tư pháp. Tiêu chuẩn này được quản lý bởi Ủy ban kỹ thuật LegalDocML thuộc tổ chức OASIS (Organization for the Advancement of Structured Information Standards) và chính thức được phê duyệt phiên bản 1.0 vào năm 2018 @oasis2018akomantoso.

// Mục tiêu cốt lõi của Akoma Ntoso là biến các văn bản pháp luật từ dạng dữ liệu phi cấu trúc (chỉ dành cho người đọc như PDF, Word) thành dữ liệu có cấu trúc ngữ nghĩa, hỗ trợ các hệ thống máy tính tự động trích xuất, phân tích và truy hồi thông tin chính xác.

// Kiến trúc kỹ thuật của Akoma Ntoso phân tách văn bản thành các thành phần ngữ nghĩa rõ ràng, được bao bọc trong các thẻ XML nghiêm ngặt @oasis2018akomantoso:
// - Dữ liệu đặc tả (Metadata): Chứa các thông tin về vòng đời văn bản như ngày ban hành, ngày có hiệu lực, trạng thái sửa đổi, và các định danh duy nhất (URI/ IRI).
// - Thân văn bản (Body): Phân chia nội dung theo hệ thống phân cấp pháp lý bằng các thẻ định dạng ngữ nghĩa như `<act>` (Đạo luật), `<chapter>` (Chương), `<article>` (Điều), `<paragraph>` (Khoản), và `<point>` (Điểm).
// - Đính kèm (Attachments): Quản lý các phụ lục hoặc bảng biểu đi kèm.

// === Các hướng tiếp cận mô hình hóa tri thức pháp lý
// ==== Bốn hướng tiếp cận trên thế giới   
// Để máy tính có thể tra cứu và suy luận trên văn bản pháp luật thay vì chỉ đọc như văn bản thuần, tri thức pháp lý cần được mô hình hóa dưới một dạng biểu diễn có cấu trúc. Trên thế giới, các hướng tiếp cận chính có thể chia thành bốn nhóm bổ trợ cho nhau. Nhóm thứ nhất là chuẩn hóa cấu trúc tài liệu bằng các đặc tả máy đọc được như FRBR, Akoma Ntoso, ELI (European Legislation Identifier) hay LegalRuleML, mục tiêu là phân tách văn bản thành các thành phần ngữ nghĩa (đạo luật, chương, mục, điều, khoản, điểm) và gán định danh bền vững cho từng thành phần. Nhóm thứ hai là bản thể học (ontology) và Web ngữ nghĩa, biểu diễn khái niệm và quan hệ pháp lý bằng các bản thể học (ví dụ LKIF-Core) cùng dữ liệu liên kết, cho phép suy luận logic trên các ràng buộc khái niệm. Nhóm thứ ba là đồ thị tri thức (Knowledge Graph), lưu trữ thực thể và quan hệ dưới dạng đồ thị để truy vấn đa bước và neo căn cứ. Nhóm thứ tư, gần đây, là biểu diễn dựa trên mô hình ngôn ngữ và vector nhúng (embedding), dùng các vector ngữ nghĩa để đo mức liên quan. Trong thực tế, các hệ thống tiên tiến thường lai ghép nhiều nhóm, và đề tài này cũng đi theo hướng lai: kết hợp chuẩn cấu trúc (FRBR + Akoma Ntoso) với đồ thị tri thức trên Neo4j để phục vụ kiến trúc GraphRAG.
// ==== Thực trạng trong nước
// Đối với tiếng Việt, mô hình hóa tri thức pháp lý là một bài toán tài nguyên hạn chế do dữ liệu gán nhãn ít và văn bản luật có cấu trúc, thuật ngữ đặc thù. Dù vậy, đã hình thành một số dòng nghiên cứu đáng chú ý. 
// - Hướng mô hình ngôn ngữ chuyên miền: Một trong những công trình đặt nền cho Legal NLP tiếng Việt là VNLawBERT @9335906, đề xuất tiếp tục tiền huấn luyện BERT trên kho văn bản pháp luật tiếng Việt rồi tinh chỉnh cho bài toán chọn câu trả lời; ; tiền huấn luyện chuyên miền giúp nâng F1 từ khoảng 87% lên 90,6% so với BERT tổng quát. Song song, các cuộc thi ALQAC và COLIEE cung cấp bộ dữ liệu chuẩn cho truy xuất văn bản và hỏi đáp pháp lý, thúc đẩy các mô hình biểu diễn và xếp hạng cho miền pháp lý tiếng Việt. Tuy nhiên, hướng này biểu diễn tri thức chủ yếu ở dạng ẩn trong tham số mô hình, khó truy vết căn cứ và không phản ánh được cấu trúc phân cấp hay quan hệ liên văn bản của luật.
// - Hướng ontology:  Nguyễn Ngọc Vũ @nguyenngocvu2020ontology nghiên cứu kỹ thuật nâng cấp và làm giàu bản thể học miền (điển hình là bản thể học khí hậu Việt Nam) từ nguồn tài nguyên Web, rồi ứng dụng vào tìm kiếm ngữ nghĩa và hỏi đáp cho lĩnh vực tài nguyên và môi trường; hệ thống đã được triển khai thực tế tại Bộ Tài nguyên và Môi trường. Công trình cho thấy ontology giúp biểu diễn khái niệm miền tường minh và hỗ trợ truy vấn bằng ngôn ngữ tự nhiên, nhưng phạm vi gắn với miền tài nguyên, môi trường (không phải văn bản quy phạm pháp luật) và thiên về tầng khái niệm hơn là tầng cấu trúc, hiệu lực của văn bản luật.
// - Hướng tích hợp bàn thể học và đồ thị tri thức: Dòng nghiên cứu hệ thống và gần đề tài nhất là nhóm tại Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM (Nguyễn Đình Hiển, Phạm Thị Vương và cộng sự) với mô hình Legal-Onto / Legal-Onto Graph @nguyenngocvu2020ontology @ngo2024ontology. Cách tiếp cận này dùng kiến trúc hai tầng: tầng ontology định nghĩa cấu trúc khái niệm và ràng buộc logic của hệ thống văn bản luật, còn tầng đồ thị tri thức chứa dữ liệu thực và các liên kết ngữ nghĩa – bao gồm quan hệ trích dẫn, sửa đổi, thay thế giữa luật, nghị định và văn bản hướng dẫn. Từ hướng này, nhóm đã xây dựng bản đồ tri thức và dữ liệu liên kết trên quy mô khoảng 325.000 văn bản pháp luật Việt Nam @nguyenngocvu2020ontology, đề xuất thuật toán truy vấn ngữ nghĩa (phân rã hình sao) chuyển hỏi đáp từ truy xuất văn bản sang tìm kiếm trên đồ thị, và cơ chế cập nhật tri thức bán tự động bằng so khớp ngữ nghĩa đa mức để phát hiện các thay đổi (bổ sung/bãi bỏ/sửa đổi) giữa các phiên bản văn bản. Gần đây, hướng này được kết hợp với sinh tăng cường truy xuất (RAG) @pham2026integrating: một đồ thị tri thức "nhận biết văn bản" giữ nguyên cấu trúc phân cấp của luật được dùng làm ngữ cảnh cho LLM, thử nghiệm trên các miền Giao dịch điện tử, Đất đai và Lao động đạt độ chính xác trả lời 85,7%, vượt mức tham chiếu BM25 (62,3%) và LLM thuần (71,5%). Ngoài ra, cũng đã có nghiên cứu xây dựng đồ thị tri thức cho án lệ Việt Nam bằng đồ thị dị chủng @hoang2023constructing, cho thấy đồ thị là biểu diễn phù hợp không chỉ cho văn bản quy phạm mà cả cho bản án.
// ==== Đối với cấu trúc các cạnh trong đồ thị
// Phần lớn đồ thị tri thức pháp luật tiếng Việt hiện hành (SBV-LawGraph, và các đồ thị "phẳng" báo cáo trong DST-2026, ViHERMES) chỉ khai thác vài nhóm cạnh cơ bản: 
// - Cạnh bao hàm cấu trúc: nối văn bản từ chương đến điều, nhưng thường dừng ở mức Điều, gộp Khoản và Điểm vào nội dung Điều.
// - Cạnh tham chiếu/trích dẫn ở mức văn bản: "văn bản A dẫn chiếu văn bản B", hiếm khi phân giải xuống tới điều/khoản/điểm cụ thể.
// - Cạnh sửa đổi cũng ở mức văn bản: "văn bản A sửa đổi văn bản B" nhưng chưa thể hiện điều/khoản/điểm nào được sửa, chưa thể hiện sửa đổi cho mục đích: loại bỏ, thay thế, bổ sung, và có hiệu lực từ khi nào.
// Trong Legal-Onto Graph @nguyenngocvu2020ontology @ngo2024ontology, hệ có mô hình quan hệ trích dẫn/sửa đổi/thay thế đầy đủ nhất trong nước, vẫn đặt các quan hệ này ở tầng khái niệm và mức văn bản, tối ưu cho độ chính xác hỏi đáp. Hệ quả là hai loại cạnh mang tính quyết định cho bài toán rà soát rủi ro pháp lý vẫn còn khuyết trong các đồ thị tiếng Việt hiện có:
// - Cạnh sửa đổi được cụ thể hóa tới mức thành phần. Thay vì một cạnh phẳng A thể hiện sự sửa đổi liên kết đến B, cần biến mỗi hành vi sửa đổi thành một nút sự kiện mang loại (thay thế / bổ sung / bãi bỏ) và trỏ chính xác tới Điều/Khoản/ Điểm bị tác động. Đây là điều kiện cần để trả lời "điều khoản này còn hiệu lực không, bị gì thay?".
// - Cạnh phiên bản theo thời gian: các quan hệ nối một phiên bản hiệu lực của đạo luật tới đúng tập điều khoản đang có hiệu lực tại một mốc thời gian, và nối một phiên bản của điều luật tới phiên bản kế tiếp. Không có nhóm cạnh này thì không thể truy vấn "điều luật tại một thời điểm" và không tránh được việc trích dẫn văn bản đã hết hiệu lực, một kiểu lỗi điển hình của RAG pháp lý.
// Đây chính là khoảng trống về cạnh mà đề tài lấp: theo khảo sát của nhóm, chưa tìm thấy công trình tiếng Việt nào mô hình hóa đồng thời (i) cạnh sửa đổi cụ thể hóa tới mức Điều/Khoản/Điểm và (ii) cạnh phiên bản thời gian theo FRBR.
// ==== Hướng đi của đề tài 
// Các nghiên cứu trong nước ở trên chủ yếu tối ưu cho độ chính xác hỏi đáp trên tầng khái niệm và quan hệ liên văn bản. Đề tài này kế thừa tinh thần tích hợp đồ thị tri thức nhưng chuyển trọng tâm sang cấu trúc, hiệu lực và định danh để phục vụ bài toán rà soát rủi ro pháp lý trong JD, với ba điều sau:

// Thứ nhất, phân đoạn và neo tới mức thành phần. Thay vì chỉ mô hình khái niệm, đề tài dùng chuẩn cấu trúc Akoma Ntoso để tách văn bản đến mức Điều/Khoản/Điểm và gán định danh chuẩn, bảo đảm khả năng neo căn cứ chính xác và liên thông với hệ thống pháp lý bên ngoài. Cây cấu trúc được dựng đủ 7 tầng (), trong đó Điều và Điểm là đơn vị truy xuất chính.

// Thứ hai, đưa vào tầng thời gian FRBR (Work/Expression) để trả lời truy vấn "điều luật tại một thời điểm" và tránh trích dẫn phiên bản đã hết hiệu lực — khía cạnh thời gian ít được nhấn mạnh trong các công trình thiên về hỏi đáp.

// Thứ ba, mục tiêu đầu ra là cảnh báo có căn cứ kiểm chứng được cho từng đoạn JD, chứ không đơn thuần là câu trả lời; trọng tâm dịch chuyển từ độ chính xác trả lời sang tính truy vết và khả năng kiểm chứng của căn cứ.

= Giới thiệu đề tài
== Lý do chọn đề tài
 Thị trường lao động trực tuyến giúp ứng viên tiếp cận nhiều cơ hội việc làm hơn, nhưng cũng làm tăng nguy cơ ứng viên phải tự đánh giá các điều khoản tuyển dụng phức tạp trong thời gian ngắn. Đối với nhóm sinh viên mới tốt nghiệp và người lao động trẻ, các nội dung như thử việc, thời giờ làm việc, tiền lương, bảo hiểm, cam kết đào tạo, giữ giấy tờ cá nhân hoặc điều kiện chấm dứt hợp đồng thường khó được kiểm chứng nếu chỉ đọc bản các tin tuyển dụng (JD) theo cách thủ công. Khi JD thiếu minh bạch hoặc chứa điều khoản có dấu hiệu không phù hợp với pháp luật lao động, ứng viên có thể đưa ra quyết định bất lợi trước khi hiểu rõ quyền và nghĩa vụ của mình.

Từ thực tế đó, đề tài hướng đến xây dựng một nền tảng kết nối việc làm có khả năng hỗ trợ nhận diện rủi ro pháp lý trong thông tin tuyển dụng. Hệ thống không thay thế hoạt động tư vấn pháp luật chuyên nghiệp, mà đóng vai trò như một công cụ cảnh báo sớm: phân tích nội dung JD, đánh dấu các đoạn có nguy cơ, truy xuất căn cứ pháp luật liên quan và gợi ý cách diễn đạt rõ ràng hơn cho nhà tuyển dụng. Cách tiếp cận này kết hợp xử lý ngôn ngữ tự nhiên, mô hình ngôn ngữ lớn, truy xuất thông tin pháp lý và cơ sở tri thức pháp luật.
== Mục tiêu của đề tài 
Đề tài hướng đến việc xây dựng hệ thống tuyển dụng và tìm việc trực tuyến tích hợp mô hình ngôn ngữ lớn (LLM) để hỗ trợ rà soát pháp lý đối với nội dung tuyển dụng và ứng tuyển. Hệ thống kết nối ứng viên với nhà tuyển dụng, hỗ trợ quản lý quy trình tuyển dụng và nhận diện các dấu hiệu có nguy cơ ảnh hưởng đến quyền lợi người lao động dựa trên căn cứ pháp luật liên quan.

Các mục tiêu cụ thể gồm:

- Khảo sát quy trình tuyển dụng, tìm việc trực tuyến và các yêu cầu nghiệp vụ; từ đó phân tích, thiết kế hệ thống phù hợp với ba nhóm người dùng: ứng viên, nhà tuyển dụng và quản trị viên.
- Xây dựng cơ chế đăng ký, đăng nhập, xác thực và phân quyền, bảo đảm người dùng truy cập đúng chức năng và phạm vi dữ liệu được phép.
- Xây dựng phân hệ ứng viên, hỗ trợ quản lý hồ sơ và CV, tìm kiếm tin tuyển dụng, nộp hồ sơ và theo dõi quá trình ứng tuyển.
- Xây dựng phân hệ nhà tuyển dụng, hỗ trợ quản lý thông tin doanh nghiệp, tin tuyển dụng, hồ sơ ứng viên và theo dõi số liệu tổng quan.
- Xây dựng phân hệ quản trị viên, hỗ trợ quản lý tài khoản, xác minh doanh nghiệp, kiểm soát tin tuyển dụng và giám sát hoạt động hệ thống.
- Tích hợp LLM kết hợp dữ liệu pháp luật để hỗ trợ rà soát nội dung tuyển dụng và ứng tuyển, giải thích các nguy cơ được phát hiện và cung cấp căn cứ tham khảo.
- Vận dụng React, TanStack Start, Vite, Spring Boot, PostgreSQL và dịch vụ lưu trữ tệp để xây dựng hệ thống có khả năng bảo trì, mở rộng và bảo vệ dữ liệu người dùng.
- Thực hiện kiểm thử chức năng, tích hợp API, xác thực và phân quyền; triển khai hệ thống demo và hoàn thiện mã nguồn, cơ sở dữ liệu cùng tài liệu phục vụ bàn giao và báo cáo đồ án.

