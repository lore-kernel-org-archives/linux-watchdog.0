Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027375;
	b=UdzhefK1wLMB8t9K5f93JLv3y4sxNAhVSO0F+89y8q8P5l/Lh2WEpqP2/zBT6r3YLOnB
	 5fAnFsX5PqUUFXJ0+J77zn+Hqp8uRzSAOn0/Luti7QfG+RuChICtsjIMRus8Vn9/mf9dy
	 /KHhSegHSjNMfi581nhl5P94yWlmtyQ2ZQ/w71gmAgJbk1fKbb1WNNClPo0M3O68Pr0yo
	 fP4t9xphWjtEpeOndFErRDfd5PA8UcQOpwA7BwMMQnZUFbjk+c0/W23Nt2htVxZzdA9Gt
	 EqsVYZ8b5LmiW2hUByit7WBqEv3aq2oRkJIKYmHHdSgQU2SQU9OlpGM4cEuDITce1pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dwvdeae0scfC7VWHq2UyB8p24p/xlKWyl/ykyPWUAr4=;
	b=gqDxGOenRkyHU33iP6OC6Pn0dm1kZesUcYhsYrdlscw8xxVc5EP8/Bm/UVqZg34T2CRz
	 SX8DuJ92G29AHddgMALfoPkgtIBkA9+m3EqM/MhGvothfmvVgeZb3samGjy2cy0Q/l3L+
	 V9AUjRpyJoELp5tlw5DGt/uD9kPSY3R0taZrPj+rbpmwqkQXj7rlqTsNjCm2r1XfTYIGi
	 WPGfNZTdXkQ1YPj0szT6KFoQDDChGatwTbqfuEZKYFMYwFVvxloJ/EK+1Qsr+6czdxLXA
	 ekGLW3E8aloYOrur7fFsHd9zUEll88v7c/vYDApdw3sCP+slKHK31skUUiEeOV4FYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFJXqXeu;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA81606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFJXqXeu
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso9085ad.2
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027375; x=1797632175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwvdeae0scfC7VWHq2UyB8p24p/xlKWyl/ykyPWUAr4=;
        b=LFJXqXeugt62EOO2gDwyFAEk3R4nQatXXl6zU6SlaQ6edRkVtnuuotrVnE6KXoPz/a
         LnUcz1NrYFxVKURso+s3L1mD4lCdAsssEFekVjOEDHO9X4j0BkkV+W/A9ga5HKh9Hvvs
         yb54rT/HVepqgtLutU9V+zwHGXByns4wE7P2q6/vhUgjDxtd5B02NsJS/ybU92ALPVxK
         wlRANZ4Jqxq9yzH6xrSMgm/3qWkXH0OGOmZstCgRCU2CAf/wSM0m8NDkcNUvZwQvm+K4
         H43OWmxV4sxRhpA/DGzK16iyEkyJTv2PUkldVimwIOKv7BZfmb3C1hhoTWRgs6+StHWB
         3yeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027375; x=1797632175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwvdeae0scfC7VWHq2UyB8p24p/xlKWyl/ykyPWUAr4=;
        b=o+DNjz9IajJ5NAid4v/de52tSOuHHr9yJAyGcYX1TfBq7sc8W4m6Gdfw0ma19FSdub
         jzPvjF+WHFwoDSBI153Z4P/C7EEonntfpFMRZisBjzK4Z5ABLGgmzDx0wRC+oGhGKpZv
         lQyN69KkCZ5m0a03e8o+pVShVAL3EQMPjkWms5wbn3q3z9nDzpml8TRdlFujkKcNHnWR
         KTJrECo1wCLMPfFiZ9QKfQFv6nYlZkjsVveZi2udJJg4PlkxjP417/gFyQi0++WdbVgX
         ZtiLIi/voEaDE27//kVRDYY67uS5mxKATWR5xK7+YIu6XN1KTwsHSzZ6cH+icveCF5xY
         1Oug==
X-Forwarded-Encrypted: i=1; AL+hErGgyJqakVBXqTBUapmhjZ3dBaczAbcP6qJ/wiweHER9udP8jOmgK6LuS72RF2fBt6g56T7j0XPsTsi7hiyy1g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhUS3gcTFOvG/X4WCiP4YF1IeJUyvU1RMVc538N7IN+99sMniP
	NN/6AKHR0OUfdofhK4q/LBbG7HMzJuFkrTo1LLud0MPUTNu6RYs9X8Gv
X-Gm-Gg: AZFdTZdJpFAMo6+mM+gI3Jpks3Qtlz4v+9JWpPtI9kHlmhIwoCIEyVlRmOP9f/IvT61
	gUuA5izcGwZvS4Fal1ktprAqaYOu279qlw0FFh1P6QWKUG8xy+zSwldCWQIkEDBNSvgkcwapTcE
	A/6kA93usy4B70Khd1DTGWpVvvCRn+eUZFuvM8hjZr6YjWgPm/F33mhatDs4c0msSJQSQlvJF/B
	jlhRRSjuaHUuqblYYTi/fh3jauGbtpjF1E8+EsdFJLnwfb7cbJuVYlrdVpksQ7YOBdF6+Ia2qH9
	4pzV+OSADQgxEqhEF9xQt+9XRqn5Ag2RBsNk3GyIwdio3fkbev4Gj4Y36Z9fiG1AHEXXYyuZCOn
	+W9IfMQv6Spchkm0IM1v9G7xIezlhjcaU19ARMPaoRci/AXe1N+KniiPAbLHzyd1bKv9C78a3Em
	m9CZfGFb+wTEe/XORIFNLhnKJqoB+/vhSJ28JIjRMu6HnBeD45S+7PmeikbyYrQ0/hNXn4BNyLj
	9opSxIbUA4au21a0UMYiGlF4TIjWDCSGHfbJHdqLUmRFxnN6JZxCAkEqRJALEtxlw59YmZyGhE7
	vcisN1vB9i6aAF0B/578AF8dNjnMafcgeRmJAZ2loKJXCJOuVTa2pR7yOwljxQTtavES1TmvYOa
	LJhh+yfxZ/LfmnqcwHUMHRELv/S4j2+11vNb4CuoiDvYdr6ATyQv9fDAYAyUp7IGPKaC0l1s6NF
	PoKloDtB9uM+KD5CaTFLJ2ZrPut7bdi8THMY0WzVwKVPMHKIkpB10qAfEZe90=
X-Received: by 2002:a17:903:32ce:b0:2f0:2c63:8bff with SMTP id d9443c01a7336-2f47bc644f5mr40518825ad.39.1797027374589;
        Fri, 11 Dec 2026 14:16:14 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a365dsm26453865ad.48.2026.12.11.14.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:16:14 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 4/5] watchdog: orion: Use device_get_match_data()
Date: Fri, 11 Dec 2026 14:16:03 -0800
Message-ID: <20261211221604.263555-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211221604.263555-1-rosenp@gmail.com>
References: <20261211221604.263555-1-rosenp@gmail.com>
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

Use device_get_match_data() to fetch the per-compatible data instead of
open-coding an of_match_device() lookup, and replace the of_device.h
include with property.h.

Also drop the fallback to the first match table entry. It was meant for
the Orion5x and Dove board files that registered a plain "orion_wdt"
platform device, but such a device has not probed since
commit 92d4fc1a1f56 ("watchdog: orion: Introduce a SoC-specific RSTOUT
mapping") made orion_wdt_get_regs() pick the RSTOUT mapping by
compatible, which returns -ENODEV for a device without an OF node. The
last of those board files went away in commit cfaa75f0c08f ("ARM:
orion/dove/mv78xx0: remove all board files"), so the driver only binds
through its OF match table, and every entry of it carries data.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 7dcb415b938b..b28435de1d47 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -21,7 +21,7 @@
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/of.h>
-#include <linux/of_device.h>
+#include <linux/property.h>
 #include <linux/spinlock.h>
 #include <linux/stringify.h>
 
@@ -616,7 +616,6 @@ static int orion_wdt_get_regs(struct platform_device *pdev,
 static int orion_wdt_probe(struct platform_device *pdev)
 {
 	struct orion_watchdog *dev;
-	const struct of_device_id *match;
 	unsigned int wdt_max_duration;	/* (seconds) */
 	int ret, irq, pre_irq;
 
@@ -625,16 +624,10 @@ static int orion_wdt_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	spin_lock_init(&dev->lock);
-
-	match = of_match_device(orion_wdt_of_match_table, &pdev->dev);
-	if (!match)
-		/* Default legacy match */
-		match = &orion_wdt_of_match_table[0];
-
 	dev->wdt.info = &orion_wdt_info;
 	dev->wdt.ops = &orion_wdt_ops;
 	dev->wdt.min_timeout = 1;
-	dev->data = match->data;
+	dev->data = device_get_match_data(&pdev->dev);
 
 	ret = orion_wdt_get_regs(pdev, dev);
 	if (ret)
-- 
2.56.1

