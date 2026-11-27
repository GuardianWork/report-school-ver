#import "../template.typ": *
// @source ../main.typ
#pagebreak(weak: true)  // sang trang mới

= CƠ SỞ LÝ THUYẾT VÀ CÔNG NGHỆ ÁP DỤNG
// ==  Mô hình quản lý dự án phần mềm

== Phát triển phần mềm linh hoạt Agile
Nền tảng của phát triển phần mềm linh hoạt (Agile Software Development) được xác lập thông qua Tuyên ngôn Agile năm 2001 @agilemanifesto2001, bao gồm bốn giá trị cốt lõi định hướng cách tổ chức và thực hiện quá trình phát triển phần mềm. Thứ nhất, Agile ưu tiên sự trao đổi và phối hợp giữa các thành viên hơn việc phụ thuộc quá nhiều vào quy trình và công cụ. Thứ hai, phần mềm hoạt động được ưu tiên hơn việc xây dựng tài liệu đầy đủ, nhằm tập trung vào kết quả thực tế của quá trình phát triển. Thứ ba, Agile đề cao sự cộng tác thường xuyên với khách hàng để làm rõ nhu cầu và tiếp nhận phản hồi, thay vì chỉ dựa vào những thỏa thuận ban đầu. Cuối cùng, Agile khuyến khích khả năng thích ứng với những thay đổi về yêu cầu và điều kiện thực tế, thay vì tuân thủ cứng nhắc một kế hoạch đã xác định. Các giá trị này không phủ nhận vai trò của quy trình, công cụ, tài liệu hay kế hoạch mà nhấn mạnh việc ưu tiên những yếu tố giúp nhóm phát triển tạo ra phần mềm đáp ứng tốt hơn nhu cầu thực tế.

Dựa trên những giá trị và nguyên tắc này, Agile được hiểu là cách tiếp cận phát triển phần mềm đề cao tính linh hoạt, sự cộng tác và khả năng phản hồi trước thay đổi. Theo Cohen, Lindvall và Costa (2004) @cohen2004agile, Agile bao gồm nhiều phương pháp phát triển phần mềm có chung định hướng về việc tăng cường trao đổi thông tin, giảm sự phụ thuộc vào những quy trình cứng nhắc và tạo điều kiện để nhóm phát triển thích ứng với những thay đổi của yêu cầu. Do đó, Agile không quy định một quy trình phát triển duy nhất mà cung cấp nền tảng để các nhóm lựa chọn phương pháp tổ chức công việc phù hợp với đặc điểm của dự án.

Trong quá trình phát triển, Agile khuyến khích việc xây dựng phần mềm theo từng bước, thường xuyên đánh giá kết quả và tiếp nhận phản hồi để điều chỉnh sản phẩm. Cách tiếp cận này giúp nhóm phát hiện sớm những vấn đề liên quan đến yêu cầu, thiết kế và triển khai, đồng thời hạn chế rủi ro khi yêu cầu nghiệp vụ thay đổi. Tuy nhiên, hiệu quả áp dụng Agile còn phụ thuộc vào đặc điểm dự án, quy mô nhóm, mức độ tham gia của các bên liên quan và khả năng phối hợp trong quá trình phát triển @cohen2004agile.

=== Khung làm việc Scrum

Scrum là một khung làm việc (framework) gọn nhẹ, hỗ trợ các nhóm giải quyết những vấn đề phức tạp thông qua cách tiếp cận lặp và tăng trưởng. Theo Schwaber và Sutherland (2020) @schwaber2020scrum, Scrum dựa trên lý thuyết thực nghiệm và tư duy tinh gọn, trong đó các quyết định được đưa ra dựa trên những gì đã quan sát được. Ba trụ cột của Scrum bao gồm tính minh bạch (Transparency), kiểm tra (Inspection) và thích nghi (Adaptation), giúp nhóm thường xuyên đánh giá kết quả và điều chỉnh phương thức thực hiện nhằm hướng đến mục tiêu sản phẩm.

Trong Scrum, công việc được tổ chức thành các chu kỳ phát triển có thời lượng cố định gọi là Sprint, với thời gian tối đa một tháng. Mỗi Sprint hướng đến một mục tiêu cụ thể và tạo ra một phần gia tăng của sản phẩm (Increment) đáp ứng các tiêu chí chất lượng đã xác định. Scrum quy định các sự kiện gồm Sprint Planning, Daily Scrum, Sprint Review và Sprint Retrospective nhằm hỗ trợ việc lập kế hoạch, theo dõi tiến độ, đánh giá kết quả và cải tiến cách làm việc. Bên cạnh đó, Scrum xác định ba trách nhiệm chính gồm Product Owner, Scrum Master và Developers để bảo đảm việc quản lý giá trị sản phẩm và tổ chức thực hiện công việc.

Việc tổ chức công việc theo Sprint giúp nhóm duy trì mục tiêu ngắn hạn, thường xuyên đánh giá kết quả và nhận diện những vấn đề phát sinh trong quá trình phát triển. Scrum cũng cho phép điều chỉnh kế hoạch thực hiện trong Sprint khi nhóm có thêm thông tin, miễn là không làm ảnh hưởng đến Sprint Goal. Tuy nhiên, việc áp dụng đầy đủ các sự kiện và trách nhiệm của Scrum cần được xem xét dựa trên đặc điểm tổ chức và điều kiện triển khai của từng nhóm @schwaber2020scrum.

=== Phương pháp Kanban

Kanban là phương pháp quản lý công việc tập trung vào việc tối ưu hóa luồng công việc thông qua trực quan hóa quy trình, kiểm soát số lượng công việc đang thực hiện và cải tiến liên tục. Theo The Kanban Guide (2020) @kanbanguide2020, Kanban sử dụng hệ thống trực quan dựa trên cơ chế kéo (pull) để quản lý sự di chuyển của các công việc qua những trạng thái xử lý, từ đó hỗ trợ việc nhận diện điểm nghẽn và nâng cao hiệu quả thực hiện.

Một đặc điểm quan trọng của Kanban là trực quan hóa quy trình thông qua bảng công việc (Kanban Board), trong đó mỗi nhiệm vụ được biểu diễn bằng một thẻ và di chuyển qua các cột tương ứng với trạng thái xử lý. Việc trực quan hóa giúp các thành viên nắm bắt tiến độ, xác định những công việc đang được thực hiện và nhận diện các nhiệm vụ chưa hoàn thành. Cấu trúc bảng công việc có thể được điều chỉnh tùy theo đặc điểm quy trình của từng nhóm.

Khác với Scrum, Kanban không quy định các Sprint cố định hoặc hệ thống sự kiện và trách nhiệm tương tự Scrum. Thay vào đó, phương pháp này tập trung vào việc quản lý luồng công việc liên tục và cải tiến quy trình dựa trên kết quả quan sát thực tế. Kanban có thể được áp dụng độc lập hoặc kết hợp với những phương pháp quản lý khác tùy theo nhu cầu tổ chức công việc của nhóm @kanbanguide2020.

Đối với đề tài này, các nguyên tắc của Kanban phù hợp với nhu cầu quản lý công việc linh hoạt của nhóm. Tuy nhiên, để bảo đảm sự phối hợp và duy trì định hướng phát triển chung, nhóm kết hợp các nguyên tắc này với hoạt động lập kế hoạch và đánh giá định kỳ được kế thừa từ Scrum.

=== Phương pháp Scrumban

Scrumban là phương pháp tổ chức và quản lý công việc kết hợp các thực hành của Scrum với những nguyên tắc quản lý luồng công việc của Kanban. Theo Ladas (2009) @ladas2009scrumban, Scrumban vận dụng tư duy sản xuất tinh gọn (Lean) nhằm hỗ trợ nhóm phát triển quản lý công việc, kiểm soát lượng công việc đang thực hiện và từng bước cải tiến quy trình. Phương pháp này cho phép nhóm duy trì các hoạt động lập kế hoạch và đánh giá cần thiết, đồng thời điều chỉnh việc tiếp nhận và thực hiện nhiệm vụ dựa trên năng lực thực tế .

Về mặt tổ chức, Scrumban kết hợp các hoạt động trao đổi, lập kế hoạch và đánh giá kết quả với việc trực quan hóa quy trình. Theo Ladas (2021) @ladas2021scrumban, việc kết hợp các thực hành này giúp nhóm chú trọng hơn đến luồng công việc, nhận diện những hạn chế trong quá trình thực hiện và từng bước cải tiến phương thức phối hợp. Scrumban không áp đặt một cấu trúc tổ chức duy nhất mà cho phép điều chỉnh các thực hành để phù hợp với bối cảnh triển khai.

Vì vậy, đối với đề tài này, nhóm quyết định lựa chọn Scrumban làm phương pháp tổ chức và quản lý công việc trong quá trình phát triển hệ thống. Quyết định này xuất phát từ đặc điểm nhóm gồm ba thành viên, thời gian thực hiện đồ án có giới hạn và khối lượng công việc trải rộng trên nhiều hoạt động như phân tích yêu cầu, thiết kế, lập trình và kiểm thử. Ngoài ra, các yêu cầu nghiệp vụ có thể được điều chỉnh trong quá trình phát triển dựa trên kết quả triển khai và góp ý của giảng viên hướng dẫn.

Thay vì tổ chức các Sprint có thời lượng cố định, đề tài sẽ áp áp dụng cơ chế tiếp nhận và thực hiện công việc liên tục. Các nhiệm vụ được lựa chọn dựa trên mức độ ưu tiên, quan hệ phụ thuộc và năng lực hiện tại của thành viên. Đồng thời, nhóm duy trì các buổi trao đổi tiến độ định kỳ nhằm cập nhật kết quả, xác định khó khăn và thống nhất công việc tiếp theo. Cách tổ chức này kết hợp tính linh hoạt trong quản lý luồng công việc của Kanban với hoạt động phối hợp và đánh giá được kế thừa từ Scrum.

=== Áp dụng phương pháp Scrumban trong đề tài

Quy trình Scrumban của đề tài này được xây dựng dựa trên việc kết hợp hoạt động lập kế hoạch và trao đổi định kỳ với cơ chế quản lý luồng công việc liên tục. Mỗi nhiệm vụ được theo dõi trên bảng công việc và trải qua các trạng thái tương ứng với tiến độ thực hiện, từ khi được khởi tạo đến khi hoàn tất kiểm tra và được xác nhận hoàn thành.

#figure(
 image("../images/scrumban.png"),
  caption: [
      Quy trình làm việc của đề tài
  ],
)

==== Tổ chức và quản lý bảng công việc

Trong đề tài này, nhóm sử dụng bảng Kanban gồm bốn trạng thái chính: TO DO, IN PROGRESS, IN REVIEW và DONE. Mỗi nhiệm vụ được biểu diễn bằng một thẻ công việc, thể hiện nội dung, người phụ trách, mức độ ưu tiên và tiến độ thực hiện.

- TO DO: Các nhiệm vụ đã được xác định, phân công và sắp xếp mức độ ưu tiên nhưng chưa bắt đầu thực hiện.

- IN PROGRESS: Các nhiệm vụ đang được triển khai và tự kiểm tra bởi thành viên phụ trách.

- IN REVIEW: Các nhiệm vụ đã hoàn thành bước triển khai và đang được thành viên khác kiểm tra chéo.

- DONE: Các nhiệm vụ đã đáp ứng yêu cầu, hoàn tất kiểm tra và được xác nhận hoàn thành.

==== Luồng thực hiện công việc

Mỗi nhiệm vụ được thực hiện theo quy trình gồm bốn bước:

- Lập kế hoạch: Nhóm phân tích yêu cầu thành các nhiệm vụ cụ thể, xác định người phụ trách, mức độ ưu tiên và thời gian dự kiến hoàn thành, sau đó đưa vào TO DO.

- Triển khai: Khi có đủ năng lực thực hiện và giới hạn WIP cho phép, thành viên lựa chọn nhiệm vụ theo mức độ ưu tiên hoặc quan hệ phụ thuộc, chuyển sang IN PROGRESS để triển khai và tự kiểm tra.

- Kiểm tra chéo: Sau khi hoàn thành, nhiệm vụ được chuyển sang IN REVIEW để thành viên khác đánh giá kết quả.

- Hoàn thành: Khi kết quả triển khai đáp ứng yêu cầu và vượt qua quá trình kiểm tra, nhiệm vụ được chuyển sang DONE.

Quy trình này cho phép các thành viên thực hiện đề tài cùng tiếp nhận và hoàn thành nhiệm vụ liên tục mà không phụ thuộc vào các Sprint cố định, đồng thời bảo đảm mỗi công việc được kiểm tra trước khi xác nhận hoàn thành.

==== Trao đổi tiến độ và điều chỉnh kế hoạch

Nhóm duy trì các buổi trao đổi tiến độ khoảng hai đến ba ngày một lần, tập trung vào công việc đã hoàn thành, nhiệm vụ đang thực hiện và những khó khăn cần giải quyết. Dựa trên kết quả trao đổi và trạng thái bảng công việc, nhóm điều chỉnh mức độ ưu tiên, phân bổ nhiệm vụ và xử lý các công việc đang gây cản trở tiến độ.

Việc kết hợp bảng công việc trực quan, kiểm tra chéo và trao đổi định kỳ giúp nhóm duy trì sự phối hợp, kiểm soát chất lượng và linh hoạt điều chỉnh kế hoạch trong suốt quá trình phát triển đề tài này.

// === Xử lý ngôn ngữ tự nhiên và nhận diện rủi ro trong JD

// Xử lý ngôn ngữ tự nhiên (NLP) nghiên cứu các phương pháp biểu diễn, phân tích và khai thác thông tin từ ngôn ngữ của con người. Với đề tài này, đầu vào là văn bản JD và câu hỏi của người dùng, còn đầu ra cần có cấu trúc để phục vụ giao diện hiển thị, truy xuất căn cứ và đánh giá kết quả. Quy trình dự kiến gồm các bước: chuẩn hóa văn bản, chia đoạn, xác định nội dung cần chú ý và liên kết đoạn đó với nguồn tri thức liên quan.

// Bài toán rà soát JD được phân rã thành ba nhiệm vụ: phân loại nhóm rủi ro, xác định đoạn văn bản chứa dấu hiệu rủi ro và tìm căn cứ để giải thích. Phân loại cho biết nội dung thuộc nhóm vấn đề nào; trích xuất đoạn giúp xác định chính xác vị trí cần tô sáng; truy xuất căn cứ cung cấp tài liệu để người dùng kiểm chứng cảnh báo. Việc tách riêng các nhiệm vụ này giúp xác định được lỗi phát sinh ở bước phát hiện hay ở bước lựa chọn nguồn giải thích.

// == Mô hình LLM và RAG

// Mô hình ngôn ngữ lớn (LLM) có khả năng sinh văn bản dựa trên ngữ cảnh đầu vào. Trong định hướng của đề tài, mô hình đóng vai trò hỗ trợ diễn giải nội dung, trình bày cảnh báo và gợi ý chỉnh sửa JD. Tuy vậy, một câu trả lời trôi chảy chưa chắc đã có căn cứ xác đáng. Nghiên cứu của Magesh và cộng sự cho thấy ngay cả các công cụ nghiên cứu pháp lý ứng dụng AI, dù đã tích hợp cơ chế truy xuất tài liệu, vẫn có thể sinh ra thông tin sai @magesh2024hallucinationfreeassessingreliabilityleading.

// Sinh tăng cường bằng truy xuất (RAG) kết hợp mô hình sinh với một nguồn tri thức bên ngoài. Thay vì chỉ dựa vào thông tin đã học trong tham số của mô hình, hệ thống trước hết truy xuất các tài liệu liên quan, sau đó cung cấp chúng làm ngữ cảnh để sinh câu trả lời. Đối với GuardWork, đây là cơ sở cho định hướng tạo giải thích dựa trên nguồn tham chiếu, đồng thời cho phép người dùng kiểm tra chính các tài liệu được sử dụng.

// Quy trình dự kiến bắt đầu bằng việc chia tài liệu thành những đơn vị có ý nghĩa, gắn thông tin nguồn và lập chỉ mục. Khi nhận được một câu hỏi hoặc một đoạn JD, hệ thống tìm các đoạn liên quan, có thể xếp hạng lại để chọn ngữ cảnh phù hợp nhất, rồi yêu cầu mô hình tạo câu trả lời gắn với nguồn đã chọn. Kết quả cần phân biệt rõ ba phần: nội dung trích từ tài liệu, phần diễn giải và những thông tin còn thiếu để đánh giá trường hợp cụ thể.

// Tuy nhiên, RAG không tự bảo đảm rằng tài liệu được truy xuất là chính xác hay phần diễn giải phù hợp với tài liệu. Vì vậy, định hướng kiểm chứng của đề tài xét riêng ba khía cạnh: mức độ liên quan của nguồn, khả năng nguồn hỗ trợ cho nhận định, và sự nhất quán giữa kết luận với bằng chứng. Các cảnh báo và gợi ý của AI chỉ đóng vai trò đầu vào hỗ trợ rà soát; quyết định kiểm duyệt và điều kiện công bố vẫn tuân theo quy trình nghiệp vụ của nền tảng.

== Nền tảng công nghệ
// nptchiko - 15:51
Như đã trình bày ở Chương 1, đề tài hướng đến xây dựng một nền tảng kết nối việc làm trực tuyến tích hợp Trí tuệ nhân tạo nhằm hỗ trợ nhận diện rủi ro pháp lý trong tin tuyển dụng và tra cứu căn cứ pháp luật lao động. Để đáp ứng đồng thời hai nhóm yêu cầu này, hệ thống được thiết kế gồm hai thành phần chính: nền tảng tuyển dụng trực tuyến phục vụ ứng viên, nhà tuyển dụng và quản trị viên; cùng phân hệ AI sử dụng mô hình ngôn ngữ lớn kết hợp kỹ thuật RAG để phân tích nội dung tuyển dụng và truy xuất căn cứ pháp luật liên quan.

Việc lựa chọn công nghệ được dựa trên các tiêu chí: khả năng đáp ứng yêu cầu chức năng của hệ thống, tính ổn định, mức độ phổ biến, tài liệu hỗ trợ, khả năng mở rộng và sự phù hợp với phạm vi phát triển của dự án. Trong đó, Spring Boot đảm nhận việc xây dựng hạ tầng phía máy chủ (backend) và cung cấp REST API - cơ chế cho phép backend trao đổi dữ liệu với phía giao diện người dùng (frontend), React và TanStack Start kết hợp với Vite để phát triển frontend, PostgreSQL để quản lý dữ liệu nghiệp vụ, Cloudinary để lưu trữ CV và tài nguyên đa phương tiện, cùng LangChain kết nối mô hình ngôn ngữ lớn với kho văn bản pháp luật để phân tích rủi ro và trả lời truy vấn. Các công nghệ này được trình bày cụ thể ở các mục tiếp theo.


=== Spring Boot (v4.1.1)
Spring Boot là một framework phát triển ứng dụng Java dựa trên hệ sinh thái Spring, giúp khởi tạo và cấu hình hạ tầng phía máy chủ (backend) nhanh chóng thông qua việc tự động cấu hình nhiều thành phần phổ biến như máy chủ web, truy cập cơ sở dữ liệu, bảo mật và kiểm thử, nhờ đó giảm đáng kể khối lượng cấu hình thủ công.

\

Trong hệ thống, Spring Boot đóng vai trò là backend trung tâm tiếp nhận yêu cầu từ phía giao diện người dùng, xử lý nghiệp vụ đăng tin, tìm kiếm tin tuyển dụng, quản lý người dùng, xác thực, và điều phối các tính năng AI như tư vấn pháp luật Lao động hoặc rà soát minh bạch tin tuyển dụng. Ngoài ra cũng chịu trách nhiệm kết nối tới cơ sở dữ liệu PostgreSQL và các dịch vụ bên ngoài.

\

Spring Boot được lựa chọn vì có hệ sinh thái trưởng thành, cấu trúc dự án rõ ràng và khả năng mở rộng tốt. Hệ sinh thái Spring cung cấp sẵn nhiều giải pháp cho phát triển REST API, xác thực, truy cập cơ sở dữ liệu, kiểm thử và triển khai, giúp nhóm phát triển tập trung vào nghiệp vụ tuyển dụng và AI thay vì xây dựng hạ tầng từ đầu.
=== React, TanStack Start và Vite
React là thư viện xây dựng giao diện từ các thành phần có thể tái sử dụng. TanStack Start là framework dựa trên React, sử dụng TanStack Router để tổ chức các tuyến đường theo cấu trúc tệp. Vite cung cấp máy chủ phát triển và công cụ đóng gói ứng dụng để triển khai.

\

GuardWork sử dụng React và TypeScript để xây dựng giao diện tìm kiếm việc làm, theo dõi hồ sơ ứng tuyển, quản lý tin tuyển dụng và hỏi đáp pháp luật lao động. Các tuyến đường được tổ chức theo từng khu vực chức năng. Hai cổng dùng chung mã nguồn frontend và chạy ở các chế độ Vite riêng. Cổng công khai phục vụ ứng viên và nhà tuyển dụng, còn cổng nội bộ phục vụ nhân viên nền tảng.

\

Giao diện trao đổi dữ liệu với Spring Boot qua REST API. Trong môi trường phát triển, Vite chuyển tiếp các yêu cầu tới đường dẫn `/api` sang backend. Backend xác thực người dùng và kiểm tra quyền truy cập đối với từng yêu cầu.


=== PostgreSQL (v18.6)
PostgreSQL là hệ quản trị cơ sở dữ liệu quan hệ mã nguồn mở, tuân thủ chuẩn SQL, ràng buộc dữ liệu, hỗ trợ đầy đủ đặc tính ACID, chỉ mục, truy vấn phức tạp và nhiều kiểu dữ liệu nâng cao.

\

PostgreSQL là cơ sở lưu trữ dữ liệu chính của hệ thống, lưu thông tin người dùng, công ty, tin tuyển dụng, đơn ứng tuyển và kết quả đánh giá minh bạch. Cơ sở dữ liệu cũng phục vụ các truy vấn tìm kiếm, lọc và phân loại tin tuyển 
dụng.

\

Hệ thống cần làm việc với dữ liệu có tính quan hệ cao như một tin tuyển dụng liên quan tới công ty, vị trí, kỹ năng và hồ sơ. Khả năng đảm bảo tính toàn vẹn dữ liệu, hỗ trợ truy vấn phức tạp giúp PostgreSQL phù hợp hơn so với các giải pháp lưu trữ phi quan hệ cho phần nghiệp vụ chính của hệ thống. Hệ thống có thể đảm bảo một tin tuyển dụng luôn liên kết đúng với công ty đăng tin, đồng thời dữ liệu ứng tuyển không bị thiếu hoặc trùng lặp

=== Cloudinary (v1.1)
Cloudinary là một dịch vụ quản lý phương tiện truyền thông trên nền tảng đám mây, cung cấp giải pháp lưu trữ, xử lý, tối ưu hóa và phân phối tài nguyên phương tiện (hình ảnh, tệp tài liệu) thông qua mạng phân phối nội dung (CDN).

\

Cloudinary được dùng để lưu ảnh đại diện người dùng, hồ sơ xin việc (CV) và các tài liệu liên quan. Hệ thống không cần tự vận hành máy chủ lưu trữ tệp; thay vào đó, frontend có thể upload lên Cloudinary và backend lưu đường dẫn của tài nguyên đó vào PostgreSQL.

\

Việc dùng Cloudinary giúp giảm chi phí vận hành hạ tầng lưu trữ với các gói miễn phí có sẵn. Ngoài ra, hỗ trợ tạo liên kết truy cập có chữ ký (Signed URLs) và tự động đóng truy cập khi hết hạn, đảm bảo chỉ những người dùng có thẩm quyền đối với tài nguyên mới được phép truy cập, tăng tính bảo mật.

=== Langchain
LangChain là một framework phục vụ phát triển ứng dụng dựa trên mô hình ngôn ngữ lớn (LLM), cung cấp các thành phần để kết nối mô hình AI, quản lý prompt, truy xuất ngữ cảnh, gọi công cụ và xây dựng luồng hội thoại hoặc tác vụ tự động.

\

LangChain được sử dụng để xây dựng các tính năng AI bao gồm
Trợ lý tư vấn pháp luật Lao động: tiếp nhận câu hỏi của người dùng, truy xuất nội dung pháp luật hoặc cơ sở kiến thức liên quan, sau đó tạo câu trả lời có ngữ cảnh;
Rà soát minh bạch tin tuyển dụng: phân tích nội dung tin đăng để phát hiện các biểu hiện thiếu rõ ràng, có thể gây hiểu lầm hoặc rủi ro cho ứng viên, ví dụ: thông tin lương mơ hồ, yêu cầu công việc không nhất quán hoặc thiếu điều kiện làm việc quan trọng.

\

LangChain giúp kết nối LLM với dữ liệu nghiệp vụ và quy trình của hệ thống một cách có cấu trúc. Thay vì chỉ gọi trực tiếp một mô hình AI, hệ thống có thể sử dụng LangChain để quản lý prompt, truy xuất tài liệu pháp lý, kiểm soát ngữ cảnh hội thoại và tích hợp kết quả AI vào nghiệp vụ backend.

== Kết luận // thêm context cho mục 2.1
// nptchiko - 15:50
Tóm lại, các công nghệ được áp dụng trong đề tài được lựa chọn nhằm phục vụ trực tiếp cho mục tiêu xây dựng nền tảng kết nối việc làm tích hợp AI hỗ trợ rà soát pháp lý. Trong đó, Spring Boot đảm nhận tầng backend và REST API; Next.js xây dựng giao diện cho ứng viên, ban tuyển dụng và nhân viên pháp lý hệ thống; PostgreSQL quản lý dữ liệu nghiệp vụ và phân quyền; Cloudinary lưu trữ CV cùng tài nguyên đa phương tiện; LangChain triển khai phân hệ AI dựa trên RAG để phân tích tin tuyển dụng, cảnh báo rủi ro pháp lý và hỗ trợ tra cứu văn bản pháp luật lao động.

Sự kết hợp giữa các công nghệ trên cho phép hệ thống vừa đáp ứng các chức năng tuyển dụng cơ bản, vừa bổ sung lớp hỗ trợ pháp lý bằng AI. Đặc biệt, việc sử dụng RAG giúp câu trả lời và cảnh báo của hệ thống dựa trên kho văn bản pháp luật được cung cấp, phù hợp với định vị của đề tài là công cụ cảnh báo sớm và tra cứu tham khảo, không thay thế tư vấn pháp luật chuyên nghiệp. Trên cơ sở các công nghệ này, chương tiếp theo sẽ trình bày phân tích và thiết kế hệ thống theo yêu cầu nghiệp vụ của ba nhóm người dùng.