# Jupyter Root on Render

**English** | [فارسی](#فارسی)

A full-featured JupyterLab container for [Render](https://render.com), running with real root access inside the container. Notebooks, Python kernel, terminal, Git and common data-science libraries all work out of the box.

Created by **CONFIGFARS** · Licensed under the **MIT License**

---

## Features

- Full JupyterLab with the classic Notebook interface
- Working Python 3 kernel (`ipykernel`) and `ipywidgets`
- Root terminal inside the browser (`apt install` works directly)
- Preinstalled: NumPy, pandas, Matplotlib, seaborn, SciPy, scikit-learn, Requests, BeautifulSoup, Pillow
- Tools: `git`, `curl`, `wget`, `tmux`, `htop`, `nano`, `build-essential`
- Token-protected access via `JUPYTER_TOKEN`

## Deploy on Render

1. Upload this folder to a GitHub repository.
2. In Render, choose **New > Blueprint** and connect the repository.
3. Render reads `render.yaml` and creates the Docker web service.
4. In the service's **Environment** settings, make sure `JUPYTER_TOKEN` is set to a long, private secret.
5. Open the service URL and sign in with the token.

## Run locally with Docker

```sh
docker build -t jupyter-root .
docker run --rm -p 10000:10000 \
  -e JUPYTER_TOKEN='replace-with-a-long-random-secret' \
  jupyter-root
```

Then open `http://localhost:10000`.

## Project files

| File | Purpose |
| --- | --- |
| `Dockerfile` | Builds the image (Python 3.12, JupyterLab, tools) |
| `start.sh` | Starts JupyterLab with `--allow-root` |
| `jupyter_server_config.py` | Jupyter server settings |
| `render.yaml` | Render Blueprint configuration |
| `welcome.md` | Welcome note placed in the workspace |

## Notes and limitations

- **Root scope:** root access is real but limited to the container. Host access, `mount` and `iptables` are not available on Render.
- **Storage:** the free Render plan has no persistent disk, so files can be lost on restart or redeploy. Attach a persistent disk (on a plan that supports it) and mount it at `/root/work` if you need persistence.
- **Sleeping:** free services may sleep after inactivity.

## Security

- `JUPYTER_TOKEN` is mandatory; the server refuses to start without it.
- Because Jupyter runs as root, anyone with the token controls the whole container. Use a long random token and never share it or commit it to GitHub.
- Intended for a trusted single user. It is not a multi-user or public hosting panel.

## License

Released under the **MIT License**.

```
MIT License

Copyright (c) 2026 CONFIGFARS

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

<a id="فارسی"></a>

<div dir="rtl" align="right">

# جوپیتر روت روی Render

[English](#jupyter-root-on-render) | **فارسی**

یک کانتینر کامل JupyterLab برای [Render](https://render.com) که داخل کانتینر با دسترسی روت واقعی اجرا می‌شود. نوت‌بوک، کرنل پایتون، ترمینال، Git و کتابخانه‌های رایج علوم داده همگی از همان ابتدا کار می‌کنند.

ساخته‌شده توسط **CONFIGFARS** · با لایسنس **MIT**

---

## قابلیت‌ها

- JupyterLab کامل به‌همراه رابط کلاسیک Notebook
- کرنل Python 3 (`ipykernel`) و `ipywidgets`
- ترمینال روت داخل مرورگر (دستور `apt install` مستقیم کار می‌کند)
- کتابخانه‌های نصب‌شده: NumPy، pandas، Matplotlib، seaborn، SciPy، scikit-learn، Requests، BeautifulSoup، Pillow
- ابزارها: `git`، `curl`، `wget`، `tmux`، `htop`، `nano`، `build-essential`
- دسترسی محافظت‌شده با توکن `JUPYTER_TOKEN`

## دیپلوی روی Render

1. این پوشه را در یک ریپوی GitHub آپلود کن.
2. در Render گزینه‌ی **New > Blueprint** را انتخاب کن و ریپو را وصل کن.
3. Render فایل `render.yaml` را می‌خواند و سرویس وب Docker را می‌سازد.
4. در بخش **Environment** سرویس مطمئن شو `JUPYTER_TOKEN` روی یک رمز طولانی و خصوصی تنظیم شده است.
5. آدرس سرویس را باز کن و با توکن وارد شو.

## اجرای محلی با Docker

```sh
docker build -t jupyter-root .
docker run --rm -p 10000:10000 \
  -e JUPYTER_TOKEN='replace-with-a-long-random-secret' \
  jupyter-root
```

سپس `http://localhost:10000` را باز کن.

## فایل‌های پروژه

| فایل | کاربرد |
| --- | --- |
| `Dockerfile` | ساخت ایمیج (پایتون ۳.۱۲، JupyterLab، ابزارها) |
| `start.sh` | اجرای JupyterLab با `--allow-root` |
| `jupyter_server_config.py` | تنظیمات سرور Jupyter |
| `render.yaml` | تنظیمات Blueprint در Render |
| `welcome.md` | یادداشت خوش‌آمدگویی داخل محیط کار |

## نکات و محدودیت‌ها

- **محدوده‌ی روت:** دسترسی روت واقعی است ولی فقط داخل کانتینر. دسترسی به میزبان، `mount` و `iptables` روی Render ممکن نیست.
- **ذخیره‌سازی:** پلن رایگان Render دیسک پایدار ندارد و فایل‌ها ممکن است با ری‌استارت یا دیپلوی دوباره پاک شوند. اگر ماندگاری لازم است، یک دیسک پایدار (در پلنی که پشتیبانی می‌کند) روی `/root/work` وصل کن.
- **خوابیدن سرویس:** سرویس رایگان ممکن است بعد از مدتی بی‌فعالیتی بخوابد.

## امنیت

- `JUPYTER_TOKEN` اجباری است و بدون آن سرور اجرا نمی‌شود.
- چون Jupyter با دسترسی روت اجرا می‌شود، هر کسی که توکن را داشته باشد کنترل کامل کانتینر را دارد. از توکن طولانی و تصادفی استفاده کن و هرگز آن را منتشر نکن یا در GitHub نگذار.
- مناسب یک کاربر مورد اعتماد است و پنل چندکاربره یا هاستینگ عمومی نیست.

## لایسنس

منتشرشده تحت **لایسنس MIT**. متن کامل لایسنس در بخش انگلیسی بالا آمده است.

حق نشر © ۲۰۲۶ — **CONFIGFARS**

</div>
