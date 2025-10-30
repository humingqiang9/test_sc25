namespace java com.example.message
namespace cpp message

/**
 * 消息类型枚举
 * 定义系统中不同类型的消息
 */
enum MessageType {
    TEXT = 1,          // 文本消息
    IMAGE = 2,         // 图片消息
    VIDEO = 3,         // 视频消息
    AUDIO = 4,         // 音频消息
    FILE = 5,          // 文件消息
    LOCATION = 6,      // 位置消息
    CONTACT = 7,       // 联系人消息
    SYSTEM = 8,        // 系统消息
    NOTIFICATION = 9,  // 通知消息
    COMMAND = 10       // 命令消息
}

// 示例：定义一个简单的消息结构体
struct Message {
    1: required MessageType msg_type,
    2: required string content,
    3: optional i64 timestamp,
    4: optional string sender_id,
    5: optional string receiver_id
}
