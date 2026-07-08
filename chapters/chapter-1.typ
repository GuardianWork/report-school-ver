#import "../template.typ": *
// @source ../main.typ
#pagebreak(weak: true)  // sang trang mới

= Tổng quan

== Giới thiệu đề tài

=== Bối cảnh và ý tưởng thực hiện
Thị trường lao động trực tuyến giúp ứng viên tiếp cận nhiều cơ hội việc làm hơn, nhưng cũng làm tăng nguy cơ ứng viên phải tự đánh giá các điều khoản tuyển dụng phức tạp trong thời gian ngắn. Đối với nhóm sinh viên mới tốt nghiệp và người lao động trẻ, các nội dung như thử việc, thời giờ làm việc, tiền lương, bảo hiểm, cam kết đào tạo, giữ giấy tờ cá nhân hoặc điều kiện chấm dứt hợp đồng thường khó được kiểm chứng nếu chỉ đọc bản mô tả công việc (JD) theo cách thủ công. Khi JD thiếu minh bạch hoặc chứa điều khoản có dấu hiệu không phù hợp với pháp luật lao động, ứng viên có thể đưa ra quyết định bất lợi trước khi hiểu rõ quyền và nghĩa vụ của mình.

Từ thực tế đó, đề tài hướng đến xây dựng một nền tảng kết nối việc làm có khả năng hỗ trợ nhận diện rủi ro pháp lý trong thông tin tuyển dụng. Hệ thống không thay thế hoạt động tư vấn pháp luật chuyên nghiệp, mà đóng vai trò như một công cụ cảnh báo sớm: phân tích nội dung JD, đánh dấu các đoạn có nguy cơ, truy xuất căn cứ pháp luật liên quan và gợi ý cách diễn đạt rõ ràng hơn cho nhà tuyển dụng. Cách tiếp cận này kết hợp xử lý ngôn ngữ tự nhiên, mô hình ngôn ngữ lớn, truy xuất thông tin pháp lý và cơ sở tri thức pháp luật.

=== Mục tiêu và chức năng chính của hệ thống
Mục tiêu tổng quát của đề tài là xây dựng hệ thống hỗ trợ ứng viên và nhà tuyển dụng rà soát thông tin tuyển dụng theo hướng minh bạch, có căn cứ và dễ sử dụng. Các chức năng chính bao gồm:

- Phân tích nội dung JD để phát hiện các đoạn có dấu hiệu rủi ro pháp lý.
- Highlight vị trí rủi ro ngay trên văn bản để người dùng biết điều khoản cần chú ý.
- Truy xuất căn cứ pháp luật lao động liên quan đến từng rủi ro.
- Gợi ý chỉnh sửa nội dung tuyển dụng theo hướng rõ ràng, hạn chế mơ hồ và bám sát quy định.
- Cung cấp trợ lý hỏi đáp pháp luật lao động dựa trên nguồn tri thức đã được truy xuất.

Trong phạm vi nghiên cứu ban đầu, báo cáo tập trung vào nền tảng học thuật và dữ liệu cho phân hệ AI rà soát JD. Hai nội dung chính gồm: xây dựng định hướng tập dữ liệu JD và tổng quan các hướng tiếp cận Legal NLP, truy xuất văn bản pháp lý, Legal QA, RAG và fine-tuning/reranking trong miền pháp lý tiếng Việt.

=== Phạm vi nghiên cứu
Đề tài tập trung vào thông tin tuyển dụng và các rủi ro liên quan đến pháp luật lao động Việt Nam. Các nhóm nội dung ưu tiên gồm tiền lương, thử việc, thời giờ làm việc, bảo hiểm, cam kết giữ giấy tờ, yêu cầu đặt cọc, điều kiện chấm dứt hợp đồng và các biểu hiện phân biệt đối xử trong tuyển dụng.

Về mặt kỹ thuật, phạm vi nghiên cứu tập trung vào ba nội dung:

- Nghiên cứu các phương pháp xử lý ngôn ngữ tự nhiên cho miền pháp lý, đặc biệt là truy xuất văn bản luật và hỏi đáp pháp lý.
- Xác định cấu trúc tập dữ liệu JD phục vụ bài toán phát hiện rủi ro, highlight đoạn vi phạm, liên kết căn cứ luật và sinh gợi ý chỉnh sửa.
- Đề xuất các baseline đánh giá ban đầu cho pipeline AI, bao gồm truy xuất từ khóa, reranking bằng mô hình ngôn ngữ và các chỉ số Precision, Recall, F1.

=== Phương pháp nghiên cứu
Phương pháp nghiên cứu được thực hiện theo hướng kết hợp nghiên cứu tài liệu và thiết kế thực nghiệm dữ liệu. Trước hết, nhóm khảo sát các công trình liên quan đến Legal NLP, đặc biệt là ALQAC 2024, COLIEE 2023 và các nghiên cứu về Retrieval-Augmented Generation (RAG) trong lĩnh vực pháp lý. Các công trình này được dùng để rút ra kinh nghiệm về xây dựng corpus pháp lý, truy xuất điều luật liên quan, fine-tuning mô hình tiếng Việt, reranking ứng viên văn bản và giảm hiện tượng hallucination khi sinh câu trả lời pháp lý.

Từ phần tổng quan tài liệu, báo cáo xác định các thành phần dữ liệu cần thiết cho bài toán rà soát JD. Thay vì chỉ thu thập văn bản JD thô, tập dữ liệu cần có nhãn phục vụ học máy và đánh giá: loại rủi ro, đoạn văn bản cần highlight, căn cứ pháp luật liên quan, mức độ nghiêm trọng và gợi ý chỉnh sửa. Nhờ đó, tập dữ liệu có thể hỗ trợ cả bài toán phân loại, trích xuất đoạn rủi ro, truy xuất căn cứ luật và sinh khuyến nghị.

== Cơ sở lý thuyết và công nghệ sử dụng

=== Cơ sở lý thuyết
Các thành phần lý thuyết chính của đề tài bao gồm:

- Xử lý ngôn ngữ tự nhiên trong miền pháp lý (Legal NLP).
- Truy xuất thông tin pháp lý (Legal Information Retrieval).
- Hỏi đáp pháp lý (Legal Question Answering).
- Mô hình ngôn ngữ lớn (Large Language Model - LLM).
- Retrieval-Augmented Generation (RAG) để sinh câu trả lời có căn cứ.
- Fine-tuning và reranking cho văn bản pháp lý tiếng Việt.
- Đánh giá mô hình phát hiện rủi ro bằng Precision, Recall và F1.

Trong đề tài này, Legal NLP được hiểu là tập hợp các kỹ thuật giúp máy tính xử lý văn bản pháp luật và văn bản tuyển dụng có yếu tố pháp lý. Khó khăn chính không chỉ nằm ở ngôn ngữ tự nhiên, mà còn ở tính chính xác của căn cứ luật, sự phụ thuộc vào ngữ cảnh và yêu cầu tránh đưa ra kết luận pháp lý không có chứng cứ.

Truy xuất thông tin pháp lý là bước tìm các điều luật, khoản, điểm hoặc văn bản có liên quan đến một truy vấn. Đối với hệ thống rà soát JD, truy vấn có thể là một đoạn mô tả công việc nghi ngờ có rủi ro, ví dụ yêu cầu ứng viên nộp bằng gốc hoặc cam kết làm việc trong thời hạn bất thường. Kết quả truy xuất là các căn cứ pháp luật giúp hệ thống giải thích tại sao đoạn văn bản đó cần được cảnh báo.

RAG là hướng tiếp cận kết hợp mô hình sinh ngôn ngữ với cơ chế truy xuất tài liệu. Thay vì để LLM trả lời chỉ dựa trên tri thức đã học, hệ thống trước hết truy xuất các văn bản luật liên quan, sau đó dùng các đoạn này làm ngữ cảnh để sinh câu trả lời hoặc gợi ý chỉnh sửa. Trong lĩnh vực pháp lý, RAG đặc biệt quan trọng vì giúp giảm khả năng mô hình bịa căn cứ luật hoặc diễn giải vượt quá dữ liệu đã có.

=== Công nghệ sử dụng
Các công nghệ dự kiến sử dụng trong đề tài gồm:

- Python cho xử lý dữ liệu, xây dựng pipeline NLP và thử nghiệm mô hình.
- Các thư viện xử lý ngôn ngữ tự nhiên và mô hình transformer để huấn luyện hoặc fine-tuning.
- BM25/QLD cho baseline truy xuất văn bản.
- Mô hình BERT, mBERT, sBERT hoặc T5/ViT5 cho biểu diễn ngữ nghĩa và reranking.
- Neo4J để lưu trữ đồ thị tri thức pháp luật.
- GraphRAG để kết hợp truy xuất đồ thị tri thức với mô hình ngôn ngữ.
- Backend và frontend của nền tảng kết nối việc làm để tích hợp kết quả phân tích JD.

== Tổng quan tài liệu liên quan

=== Bài toán Legal NLP và truy xuất căn cứ pháp luật
Các nghiên cứu gần đây cho thấy xử lý ngôn ngữ tự nhiên trong miền pháp lý thường tập trung vào hai nhóm bài toán chính: truy xuất văn bản pháp lý và hỏi đáp pháp lý. ALQAC 2024 định nghĩa tác vụ truy xuất văn bản pháp lý là tìm các điều luật phù hợp với một câu hỏi đầu vào trong một corpus pháp luật, còn tác vụ hỏi đáp pháp lý yêu cầu hệ thống tạo câu trả lời dựa trên một hoặc nhiều văn bản pháp luật liên quan [1]. COLIEE 2023 cũng tổ chức các tác vụ tương tự trên án lệ và luật thành văn, bao gồm truy xuất vụ án, xác định quan hệ entailment, truy xuất điều luật và trả lời đúng/sai dựa trên luật [2].

Điểm chung của các cuộc thi này là hệ thống không thể chỉ trả lời theo cảm tính ngôn ngữ. Kết quả cần gắn với tài liệu pháp lý cụ thể, có thể đánh giá bằng các nhãn ground truth và các chỉ số định lượng. Điều này rất phù hợp với bài toán rà soát JD trong đề tài: khi một đoạn JD bị đánh dấu là có rủi ro, hệ thống cần chỉ ra đoạn nào có vấn đề, loại rủi ro là gì và căn cứ pháp luật nào được dùng để giải thích cảnh báo đó.

Từ góc nhìn dataset, ALQAC và COLIEE cho thấy dữ liệu pháp lý nên được tổ chức thành các cặp hoặc bộ nhiều thành phần, ví dụ câu hỏi - điều luật liên quan, truy vấn - tài liệu liên quan, hoặc mệnh đề - nhãn entailment. Với bài toán JD, cấu trúc tương tự có thể được chuyển thành JD - đoạn rủi ro - căn cứ luật - nhãn rủi ro - gợi ý chỉnh sửa. Đây là nền tảng để đánh giá mô hình theo hướng có giám sát thay vì chỉ kiểm thử thủ công.

=== Các hướng truy xuất văn bản pháp lý
Một hướng tiếp cận phổ biến trong Legal Information Retrieval là kết hợp mô hình truy xuất từ vựng với mô hình ngữ nghĩa. Trong ALQAC 2024, đội NOWJ sử dụng các mô hình từ vựng như BM25 và QLD để truy xuất nhanh các điều luật ứng viên, sau đó dùng các mô hình ngôn ngữ như mBERT, sBERT và ViMonoT5 để tính điểm ngữ nghĩa hoặc reranking [1]. Cách làm này tận dụng ưu điểm của từng nhóm mô hình: BM25/QLD hiệu quả khi truy vấn và văn bản có trùng thuật ngữ pháp lý, còn mô hình transformer hỗ trợ tốt hơn khi cách diễn đạt khác nhau nhưng nghĩa tương đồng.

BM25 là baseline quan trọng vì đơn giản, dễ triển khai và thường đạt recall tốt khi corpus có thuật ngữ chuyên ngành. Trong bài toán JD, các từ khóa như "thử việc", "giữ bằng", "đặt cọc", "lương gross", "bảo hiểm", "tăng ca" hoặc "cam kết làm việc" có thể giúp truy xuất nhanh các căn cứ luật liên quan. Tuy nhiên, chỉ dựa trên trùng khớp từ khóa sẽ không đủ, vì JD thực tế có thể dùng cách diễn đạt gián tiếp, ví dụ "ứng viên để lại giấy tờ đảm bảo" thay vì nói rõ "giữ giấy tờ gốc".

Vì vậy, các mô hình ngữ nghĩa và reranking đóng vai trò quan trọng. ALQAC 2024 fine-tune mBERT trên dữ liệu pháp lý tiếng Việt để đánh giá xác suất một điều luật có liên quan đến truy vấn. Nghiên cứu này cũng sử dụng ViMonoT5 theo hướng monoT5, trong đó mô hình sinh xác suất token đúng/sai để biểu diễn mức độ liên quan của cặp truy vấn - điều luật [1]. Đối với bài toán rà soát JD, hướng này gợi ý rằng tập dữ liệu không chỉ cần nhãn phân loại rủi ro, mà còn nên có cặp đoạn JD - căn cứ luật để huấn luyện hoặc đánh giá mô hình reranking.

COLIEE 2023 tiếp tục củng cố xu hướng kết hợp nhiều nguồn điểm truy xuất. Các đội tham gia sử dụng BM25, BERT, monoT5, Longformer, learning-to-rank và các bước tiền xử lý/hậu xử lý để cải thiện kết quả [2]. Điều này cho thấy bài toán pháp lý thường không có một mô hình đơn lẻ giải quyết tốt toàn bộ pipeline. Với đề tài này, một pipeline hợp lý có thể bắt đầu bằng BM25/QLD để lấy top-k căn cứ luật, sau đó dùng mô hình ngữ nghĩa để rerank, cuối cùng chỉ truyền các căn cứ có điểm cao vào bước giải thích hoặc sinh gợi ý.

=== Hỏi đáp pháp lý và RAG để giảm hallucination
LLM có khả năng sinh câu trả lời tự nhiên, nhưng trong lĩnh vực pháp lý, câu trả lời thuyết phục về mặt ngôn ngữ vẫn có thể sai nếu không dựa trên nguồn luật chính xác. Nghiên cứu về RAG trong Legal AI chỉ ra rằng hallucination là rủi ro nghiêm trọng vì mô hình có thể bịa thông tin, dẫn sai căn cứ hoặc diễn giải luật không có nền tảng [3]. Để giảm rủi ro này, RAG đưa bước truy xuất tài liệu vào trước bước sinh câu trả lời, buộc mô hình sử dụng ngữ cảnh từ văn bản pháp lý đã được chọn.

Trong nghiên cứu về giảm hallucination bằng RAG, hệ thống xây dựng cơ sở dữ liệu vector từ các văn bản pháp lý, chia nhỏ tài liệu thành các chunk, nhúng các chunk vào vector database và truy xuất các đoạn liên quan trước khi sinh câu trả lời [3]. Kết quả thực nghiệm cho thấy việc lựa chọn tổ hợp embedding model và LLM ảnh hưởng trực tiếp đến chất lượng câu trả lời. Hàm ý đối với đề tài là hệ thống rà soát JD cần tách rõ hai nhiệm vụ: truy xuất căn cứ luật và sinh diễn giải/gợi ý. Nếu truy xuất sai, phần sinh câu trả lời rất dễ tạo ra cảnh báo hoặc khuyến nghị không đáng tin cậy.

Trong ALQAC 2024, tác vụ hỏi đáp pháp lý sử dụng LLM như GPT, Gemini và LLaMA với nhiều template prompt khác nhau, sau đó hậu xử lý và ensemble kết quả cho các dạng câu hỏi đúng/sai, trắc nghiệm và factoid [1]. Cách làm này cho thấy prompt engineering có thể cải thiện kết quả, nhưng vẫn cần kiểm soát đầu ra, đặc biệt khi hệ thống yêu cầu câu trả lời ngắn, đúng định dạng hoặc dựa trên căn cứ cụ thể. Đối với bài toán JD, prompt sinh gợi ý chỉnh sửa nên yêu cầu mô hình chỉ sử dụng căn cứ luật được cung cấp, không tự bổ sung điều luật ngoài ngữ cảnh truy xuất.

RAG cũng phù hợp với kiến trúc GraphRAG của đề tài. Khi văn bản pháp luật được biểu diễn dưới dạng đồ thị tri thức, hệ thống có thể truy xuất không chỉ theo đoạn văn bản, mà còn theo quan hệ giữa luật, chương, mục, điều, khoản, điểm và chủ đề pháp lý. Điều này giúp bước giải thích rủi ro trong JD có thêm cấu trúc, ví dụ liên kết đoạn JD bị cảnh báo với nhóm rủi ro "thử việc" và các điều khoản liên quan trong Bộ luật Lao động.

=== Fine-tuning và reranking cho miền pháp lý tiếng Việt
Một khó khăn quan trọng của Legal NLP tiếng Việt là dữ liệu gán nhãn thường ít hơn so với tiếng Anh, trong khi văn bản pháp luật có cấu trúc và thuật ngữ đặc thù. ALQAC 2024 xử lý vấn đề này bằng cách làm giàu dữ liệu từ các website pháp luật, chuẩn hóa dữ liệu, trích xuất điều luật bằng biểu thức chính quy và fine-tune mô hình trên corpus pháp lý tiếng Việt [1]. Dữ liệu bổ sung giúp mô hình học tốt hơn quan hệ giữa câu hỏi và điều luật, đồng thời cải thiện khả năng biểu diễn ngữ nghĩa trong miền pháp lý.

Đối với đề tài, hướng này có hai hàm ý. Thứ nhất, tập dữ liệu JD nên được xây dựng theo cách có thể mở rộng dần, bắt đầu từ số lượng nhỏ nhưng có nhãn chất lượng cao, sau đó bổ sung dữ liệu từ các nguồn tuyển dụng khác nhau. Thứ hai, cần chuẩn hóa schema nhãn ngay từ đầu để tránh việc mỗi người gán nhãn theo một cách khác nhau. Một mẫu dữ liệu nên lưu tối thiểu: nội dung JD, đoạn rủi ro, loại rủi ro, căn cứ luật, nhãn đúng/sai cho cảnh báo, gợi ý chỉnh sửa và ghi chú của người gán nhãn.

Reranking đặc biệt hữu ích khi hệ thống cần chọn đúng căn cứ luật trong số nhiều điều luật ứng viên. Trong ALQAC 2024, mô hình BM25 đạt recall rất cao khi lấy top-k lớn, nhưng cần các mô hình phía sau để cải thiện precision và chọn đúng điều luật cuối cùng [1]. Với JD, nếu hệ thống cảnh báo một rủi ro về thử việc, top-k truy xuất có thể chứa nhiều điều khoản liên quan đến hợp đồng, lương, thời giờ làm việc hoặc quyền nghĩa vụ chung. Reranker giúp xếp căn cứ sát nhất lên đầu, từ đó làm cho phần giải thích và gợi ý chỉnh sửa đáng tin cậy hơn.

=== Định hướng xây dựng tập dữ liệu JD
Từ các tài liệu trên, phân hệ rà soát JD nên được triển khai theo hướng lấy dữ liệu làm trung tâm. Tổng quan tài liệu không chỉ phục vụ phần lý thuyết, mà còn dẫn tới thiết kế dữ liệu và baseline đánh giá cho bài toán phát hiện rủi ro pháp lý trong JD.

Tập dữ liệu JD nên có bốn lớp thông tin. Lớp thứ nhất là văn bản gốc của JD, bao gồm tiêu đề, mô tả công việc, yêu cầu ứng viên, quyền lợi, lương thưởng, thời gian làm việc và các điều kiện khác. Lớp thứ hai là annotation rủi ro, gồm đoạn văn bị highlight, loại rủi ro và mức độ nghiêm trọng. Lớp thứ ba là grounding pháp lý, gồm văn bản luật, điều, khoản, điểm hoặc đoạn luật liên quan. Lớp thứ tư là dữ liệu sinh khuyến nghị, gồm gợi ý chỉnh sửa và giải thích ngắn gọn cho ứng viên hoặc nhà tuyển dụng.

Về baseline, hệ thống có thể bắt đầu bằng ba mức. Mức đầu tiên là truy xuất từ khóa bằng BM25/QLD để lấy căn cứ luật ứng viên. Mức thứ hai là reranking bằng mô hình transformer tiếng Việt hoặc đa ngôn ngữ để chọn căn cứ phù hợp hơn. Mức thứ ba là sinh giải thích/gợi ý bằng LLM trong mô hình RAG, trong đó prompt chỉ được dùng các căn cứ đã truy xuất. Các chỉ số đánh giá ban đầu gồm Precision, Recall và F1 cho bài toán phát hiện rủi ro; accuracy hoặc MRR cho truy xuất căn cứ; và đánh giá thủ công có rubric cho chất lượng gợi ý chỉnh sửa.

Nguyên tắc quan trọng nhất là không để mô hình sinh kết luận pháp lý khi không có căn cứ truy xuất. Nếu một đoạn JD có vẻ đáng ngờ nhưng hệ thống không tìm được căn cứ đủ mạnh, đầu ra nên được đánh dấu là "cần kiểm tra thêm" thay vì khẳng định vi phạm. Nguyên tắc này phù hợp với mục tiêu của đề tài: hỗ trợ nhận diện rủi ro pháp lý và tra cứu căn cứ pháp luật lao động, không thay thế tư vấn pháp luật chuyên nghiệp.
