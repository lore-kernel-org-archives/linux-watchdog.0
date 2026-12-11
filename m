Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969955;
	b=N+GFZLEE5r293HcuC8SjulvTW97FCeQyQ6SMB6r7cmu/3hARmVuKeuyjVwPk5IEikOTi
	 oIu/3IdPsaiWPEPnxAJfMa84uTtfz/xNnJAW1mO1HZ0NQUMIPHdNZJdLAmXxEgygpRzoB
	 KJPGcGIOeeZqkaAEraMTDTt/9RSqzC4s9JE2DYNZqXk83obL0XVkJXEPw9NsffN/0cVoH
	 jZ+uM4rC10mOfMbJrVlLP3DEJX+aNSj2d9i2MLVy4tD9l2PPli5LapUKxqJIiPJmdvHi7
	 t7yO4u3JQRs0JUVKVKHLQDepdFqklhO5uWvQgiZihUnhgKzgCxv8YE+F/zqw05GynHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WH0rNy0JAOm7TACuecZxI8NHdT45YC6dCpCk+z4Kfxg=;
	b=x670F5P1WDrIQ4vr6hnwO4DZhSArHAyFdVfoozTtneBqcYWY+K23fO/4kZ3zmsMntblb
	 wWhRtIzLw5JopwDyB1H1GqTRQ5RQgm+VTckdy+W7Oq8eHZ4qjmlnGlFl/yT04YXK2Kcg2
	 BevyNjcLbvohCQjqRKXqCn1khuOhFGLLtdgPxEsjXKDDFrMUKaNcrutRBypmyb83BqdS3
	 eU0AzEk0o8Sq7eBqmqCGKc21O3dASxorA4yP6s0hQzJM+ZT77HV4rXViDANgFYHwjhPCd
	 9kfUtS0gwIdQlYuY8pkBCz80xx8GoJGDrM5cCXDgiNV8hmZgDlqEkm9agNiJpfwnb0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQNnRnoI;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F62606A6A2
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 06:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F62606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQNnRnoI
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso759667c88.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 22:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969953; x=1797574753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WH0rNy0JAOm7TACuecZxI8NHdT45YC6dCpCk+z4Kfxg=;
        b=vQNnRnoIPqdF8ok+S7ije7C6xRo/oOuefzzIfGN6hh2t7uF3xq0j5MR+1ytkYX0U8d
         3PdJh5SBydnciZSQdQ+jIf2eTZIjCGXiSG5mBGxvNUFedsyubrhDYHG6nl79V4dayruC
         VUGT4VBo1JJmhtCIDcOZlxIZzKWS1cqgXFtKbi7mDSy4z05DJ3nkk7g61pnz6Z8AtzY8
         S7gyApP0CDBrabaCJf6jFg9b0Fq4G/nOjPeCaAweW4XDgRiZMx8pBOXbIeYHL+cU3aMD
         8UPAYoiXHfD4bRDrZHgb3DAwukUnkQ/Nh4WQekfJjhCchaclT1kjmJstWZlDtnjKgqJ7
         NtDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969953; x=1797574753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WH0rNy0JAOm7TACuecZxI8NHdT45YC6dCpCk+z4Kfxg=;
        b=q8lOXsKzGkuQysf3Z9I9PblVehW+NI6WdsZ9j8zIIA/LwEjI3GwDmcscgEcaVnFuZF
         LCi1ihve7/CqcaLCyqDAmMiOP/1ylQiFfbEDSr0XD2H7VGDXXsTW59C9F0+eww//jKDc
         /BF+N2uy7HVbUq5V/iYtjUA+AJYkuDUTjbNSEkEVXlW6p2X7W9ldpeiTW48MfCHIfT1C
         pzCNDIfp4aHxcRQqYJArFnGsSqZEfaZtKGVt835GBff9udatXtJ656jjNJVpmyFlRnOC
         2yH5tKIQ+gPhdnIPlluDC6tcqFcmxUKG0rEK43WY9oZ0onfbw+h/JiDbibL4me1Y0q1K
         YEQQ==
X-Forwarded-Encrypted: i=1; AL+hErEgO1LdFI4yIB0qYr1+hqTZPtzmttYbXek1WmxiXPOxdpXIUUJz+oLcz+Jx0q6CoQyTCZ60Iqir7FfhVCjOXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGeHRDpCwsarjbqpD9Z9ik5sskF9Xy9C8T2ISFC8cp3MGmMfiSO
	G3qIUCb1EViFJW8PTi4YL4GhUbQWk0CNBa76HzPx1vnGj0rYCSWrbVom
X-Gm-Gg: AZFdTZdb+xab1X6da7kKxkUsyHle2FM8oh0Ara1Dd3FjscbAQUsvvULcRgkvQrCX/ka
	KUe7jTHp1UCjn92MPWWupqOKMBQqfa4JGM/6bqJsS1YAYqGTh+OwVDzOHWIFwLZFpEXn7bq+2Et
	xbHu3Gs/ufe9V1xtszupbVsfaCj9LZ3T12D5VwTEELSoSNemgThBz2lGFC71Aczs7wFA/NB+XIB
	+RCN6GDn1NZX+93qh6U/d8HZ/H9ed34owjkycqu0ut3sFq7VW4a5r5nbZVCIX1vmf0N2LdlDq8F
	FOhHb/3mZM51mhAtPqzNxclfjm0vXWa0GT/E8HY864hK5pAhMFPKTeZX1ynOnFfKD6ZZV4RBpY4
	YQe+zIbd1zX9DHdtlpJFjAWdtdG95I8tWOceGU5ZrJP6CUG6/08FWEVKXGSlBTuYwWbbsOHpAbT
	EkeQNN2Ce2KDWG5I+vAk50DTd8kXb2lN0w/ttCq12Dhjg8ITfZ484Q1juEgrjul65Yre0EdLyJD
	f3qk0pj0Lko/MYprMvwnDGCfOe1+RXkqqVprdEsxJYFjQNRgd5SOKOcek7ngclllq6ifkKAhLAD
	FVlKlsAh+V9bTi0sXPFPqa3qEgi6ObqHb3gJisou1EgwCswuE34hO5q2JoLyB7gWZDal28bOyI4
	ToRTvkJLjW/BNn+HaIB9AYoMXGZsVkgrbCNy4g7StSP2hdw3TTvPrzl5GXPHUsqxqy6w8+PVt0p
	2rds3QOa/hNDpo6t1o5ATDUyuDFt72UmapYK82bOkODh+ABNU1eE5Cdn0gaiw=
X-Received: by 2002:a05:7301:3c0b:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-389e361fa2emr1570006eec.20.1796969952521;
        Thu, 10 Dec 2026 22:19:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460535sm2430328eec.1.2026.12.10.22.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:19:11 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v1 3/5] watchdog: orion: apply a new pretimeout immediately
Date: Thu, 10 Dec 2026 22:18:34 -0800
Message-ID: <20261211061836.888341-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211061836.888341-1-rosenp@gmail.com>
References: <20261211061836.888341-1-rosenp@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Without a set_pretimeout operation the core only records a new
pretimeout, and TIMER1 keeps counting towards the old one until the
next ping. On a Linksys WRT3200ACM, setting an 8 s pretimeout one
second after pinging with a 10 s timeout produced no pretimeout event
before the next ping, and setting the pretimeout back to 0 did not
cancel an event that was already counting down.

The watchdog API only allows omitting set_pretimeout when the driver has
nothing to do but store the value, which is not the case here.

Add set_pretimeout. The pretimeout counts from the last ping, so when
the watchdog is active restart both counters with a ping.

Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 7f88783594e5..5aace40c1cb3 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -215,6 +215,21 @@ static int orion_wdt_ping(struct watchdog_device *wdt_dev)
 	return 0;
 }
 
+static int orion_wdt_set_pretimeout(struct watchdog_device *wdt_dev,
+				    unsigned int pretimeout)
+{
+	wdt_dev->pretimeout = pretimeout;
+
+	/*
+	 * The pretimeout counts from the last ping, so restart both
+	 * counters to apply it now rather than at the next ping.
+	 */
+	if (watchdog_active(wdt_dev))
+		return orion_wdt_ping(wdt_dev);
+
+	return 0;
+}
+
 static int armada375_start(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
@@ -404,6 +419,7 @@ static const struct watchdog_ops orion_wdt_ops = {
 	.start = orion_wdt_start,
 	.stop = orion_wdt_stop,
 	.ping = orion_wdt_ping,
+	.set_pretimeout = orion_wdt_set_pretimeout,
 	.get_timeleft = orion_wdt_get_timeleft,
 };
 
-- 
2.56.1

