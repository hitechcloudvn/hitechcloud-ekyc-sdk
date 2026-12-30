<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud eKYC API"></p>

# Showcase: SDK HiTechCloud eKYC API

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Đọc giấy tờ tuỳ thân và so khớp khuôn mặt trong luồng đăng ký của bạn, từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-ekyc-sdk-vi.pptx) · [PDF](hitechcloud-ekyc-sdk-vi.pdf)

## Kiểm tra giấy tờ ngay trong luồng của bạn

| Trước đây | Với dự án này |
| --- | --- |
| Nhân viên gõ lại họ tên, số giấy tờ từ ảnh | API trả về các trường đọc được từ giấy tờ |
| Ảnh giấy tờ nằm lại trong email và thư mục chung | Phiên mặc định tự xoá sau 24 giờ |
| Mỗi ngôn ngữ trong công ty lại phải viết một client riêng | Một manifest sinh ra 11 client cùng nhóm hàm, cùng cách hoạt động |
| Mỗi script xử lý hết giờ và giới hạn tần suất một kiểu | Hết giờ sau 30 giây, thử lại tối đa 3 lần, lỗi có kiểu ở mọi ngôn ngữ |

## Mỗi người một phiên

<img src="images/features-vi.png" alt="Tải ảnh lên; Đọc giấy tờ; So khớp khuôn mặt; Xoá theo yêu cầu; Một API, 11 ngôn ngữ; Tự ký yêu cầu">

## Một lượt kiểm tra từ đầu đến lúc xoá

<img src="images/flow-vi.png" alt="Tạo phiên → Tải ảnh → Xử lý và chờ → Xoá">

## Kho mã gồm những gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 6 endpoint |
| Nhóm endpoint: 2 | sessions, usage |
| hitechcloud-ekyc-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Gọi API lần đầu trong vài phút

1. Tạo khoá API tại ekyc.hitechcloud.vn
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/ekyc-sdk
cargo add hitechcloud-ekyc

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-ekyc-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1

export HITECHCLOUD_EKYC_KEY=...
export HITECHCLOUD_EKYC_SECRET=...
```

## Trước khi chạy thật

- **Không phải dịch vụ xác thực điện tử.** Chỉ đọc và so khớp, không phải dịch vụ theo Nghị định 69/2024/NĐ-CP
- **Bạn phải xin đồng ý.** Xin đồng ý trước khi tải ảnh; gói mặc định 30 yêu cầu mỗi phút, 100 lượt kiểm tra mỗi tháng
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-ekyc-sdk-vi.pdf)
