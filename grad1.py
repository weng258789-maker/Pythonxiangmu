import gradio as gr
# def reverse_text(text):
#     length = len(text)
#     return text[::-1],len(text)
# #reverse_text 反转字符串             输入          输出
# demo=gr.Interface(fn=reverse_text,inputs="text",outputs=["text","number"])
# demo.launch(share="True")

import numpy as np
import cv2
def image_to_sketch(image):
    gray_image=image.convert('L')
    inverted_image=255-np.array(gray_image)
    blurred=cv2.GaussianBlur(inverted_image,(21,21),0)
    inverted_image=255-blurred
    pencil_sketch=cv2.divide(np.array(gray_image),inverted_image,scale=256.0)
    return pencil_sketch

demo=gr.Interface(
    fn=image_to_sketch,
    inputs=gr.Image(label="上传图片", type="pil"),
    outputs=gr.Image(label="铅笔画"),
    title="图像转铅笔",
    description="将图片转为铅笔画",
)
demo.launch()
