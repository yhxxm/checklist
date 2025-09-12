FROM python:slim

WORKDIR /app

COPY m3ucheck.py .

RUN pip install selenium requests futures aiohttp aiofiles asyncio numpy

ENV TZ=Asia/Shanghai
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

RUN apt-get update && apt-get install -y cron

RUN (crontab -l 2>/dev/null; echo "0 6,18 * * * /usr/bin/python3 /app/m3ucheck.py") | crontab -

CMD ["cron", "-f"]
