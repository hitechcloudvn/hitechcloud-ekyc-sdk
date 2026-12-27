> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud eKYC API

[![CI](https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Đọc giấy tờ (CCCD/hộ chiếu) và so khớp khuôn mặt cho luồng của bạn. Đây là công cụ đọc và so khớp, không phải dịch vụ xác thực điện tử theo Nghị định 69/2024/NĐ-CP; bạn phải lấy đồng ý của chủ thể dữ liệu.

Bộ SDK chính thức cho **HiTechCloud eKYC API** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 6 endpoint trong 2 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://ekyc-api.hitechcloud.vn/v1` |
| Xác thực | Chữ ký HMAC-SHA256 trên từng yêu cầu (`X-HiTechCloud-Key-Id`, `X-HiTechCloud-Timestamp`, `X-HiTechCloud-Nonce`, `X-HiTechCloud-Signature`) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://ekyc.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/tai-lieu/ekyc-dinh-danh-dien-tu> |
| Sản phẩm | [/ekyc-dinh-danh-dien-tu](https://hitechcloud.vn/ekyc-dinh-danh-dien-tu) |
| Package Laravel | [hitechcloudvn/hitechcloud-ekyc-laravel](https://github.com/hitechcloudvn/hitechcloud-ekyc-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_EKYC_URL` | URL gốc (mặc định `https://ekyc-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_EKYC_KEY` | Khoá API (hcek_<20 hex> (key id) + secret (URL-safe base64 string, shown once)) |
| `HITECHCLOUD_EKYC_SECRET` | Secret dùng để ký yêu cầu (không bao giờ gửi đi) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

**Ký yêu cầu.** Mỗi lần gửi (kể cả thử lại) dùng timestamp mới và nonce ngẫu nhiên 32 ký tự hex; chữ ký là HMAC-SHA256 dạng hex chữ thường, khoá bằng secret, trên chuỗi `METHOD\nTARGET\nTIMESTAMP\nNONCE\nBODY_SHA256`; TARGET là đường dẫn gồm cả `/v1` cộng `?query` nếu có, BODY_SHA256 là SHA-256 hex của đúng các byte thân yêu cầu. Máy chủ cho lệch giờ ±5 phút và từ chối nonce dùng lại.

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk/releases/download/v0.2.0/hitechcloud-ekyc-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-ekyc @ git+https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-ekyc-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/ekyc-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/ekyc-sdk)) |
| Java 17+ | tải `hitechcloud-ekyc-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-ekyc:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Ekyc.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.Ekyc` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-ekyc", git: "https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-ekyc` ([crates.io](https://crates.io/crates/hitechcloud-ekyc)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-ekyc-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk.git", from: "0.2.0")`, product `HiTechCloudEkyc` |
| Dart 3.3+ / Flutter | `hitechcloud_ekyc: {git: {url: https://github.com/hitechcloudvn/hitechcloud-ekyc-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_ekyc` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `sessions` | POST | `/sessions` | Tạo phiên xác minh (201). |
| `sessions` | PUT | `/sessions/{id}/images/{kind}` | Tải một ảnh thô cho phiên. kind: front\|back\|selfie (id_card) hoặc passport\|selfie (passport). |
| `sessions` | POST | `/sessions/{id}/verify` | Xếp hàng xử lý (202). Gọi lại khi đang queued/verifying/verified trả trạng thái hiện tại. |
| `sessions` | GET | `/sessions/{id}` | Trạng thái phiên (open\|queued\|verifying\|verified\|failed), kèm kết quả khi verified; thăm dò tới verified hoặc failed. |
| `sessions` | DELETE | `/sessions/{id}` | Xoá phiên và ảnh ngay. |
| `usage` | GET | `/usage` | Mức dùng tháng này, gói và số giờ lưu dữ liệu. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

Gói mặc định: 30 yêu cầu ký/phút mỗi dịch vụ (trần 120), 100 lượt xác minh/tháng, 3 khoá; tối đa 5 lượt chờ xử lý mỗi dịch vụ; số phiên còn sống tối đa 50 × rate_per_minute. Giới hạn biên theo IP: 10 yêu cầu/giây (burst 20), tải ảnh 4/giây (burst 8), yêu cầu không ký 30/phút, 20 kết nối đồng thời. Dữ liệu tự xoá sau 24 giờ (đặt 1–720 giờ trong portal).

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
