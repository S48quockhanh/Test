from telegram import Update
from telegram.ext import ApplicationBuilder, MessageHandler, filters, ContextTypes

# Thay YOUR_BOT_TOKEN bằng token bot thật của bạn
BOT_TOKEN = "8069569737:AAG-APo5lBCN71LPWD_b46GpcN7vAj2D5h4"

async def reply(update: Update, context: ContextTypes.DEFAULT_TYPE):
    user_message = update.message.text
    await update.message.reply_text(f"Bạn vừa nói: {user_message}")

app = ApplicationBuilder().token(BOT_TOKEN).build()
app.add_handler(MessageHandler(filters.TEXT & ~filters.COMMAND, reply))

print("Bot đang chạy...")
app.run_polling()