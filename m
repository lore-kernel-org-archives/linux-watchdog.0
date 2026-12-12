Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041230;
	b=YtxLphdXm4u2Dei62xJcZCycETRB/9CdOmfATNexmplHXQKhu0Lg5/2yDvE581UK/L94
	 GwNeZsvOv113fSO+WWlP4GsTX9lRImSQdvHH+gF3Yi8XGW0xh2noYd10lHtWwPkmuAkWt
	 RzgU+6dJ/pjlfJHTjIQcFkwglOKpyEWbQ6MhqV2r7RHQiZJmIvJcMbK1fOe8aSqWva36p
	 U73aqIV77E64/W2PqXweYFQZ9jQLNgM2vFHtZX0560z5xxJ0YSxzzYmktBc6WKLyCDync
	 axbRj+WbegDQ3t4BBxYj089RUrFxnhtn70HqfzN0gVrzN14ilas5ZqedKnCSZLjMV2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0NuZJoh6gPJU7X3CggRGdY8zasHTQLgTbOXiKwW6ZpA=;
	b=WBvJi9iSYqtTpGde5poOMKRp2HW9FXYXpoJynGeiqshhb5Ofi2ETYDDG9e8CqBvsBCRg
	 CZrGA5Plgk62LSRhGcqdD96ZgBgs4kQzat8LkbwMZ2lUafFmfEr7igoLxHXXq3VgHKDy1
	 eLeCsqY5sZK2c/sDp+I3/hKsuj21XGTYrQF3QRz/QjdksTdZs0t+Zktc8W8r47BiiMowr
	 QZ2Bj9aVU1sdDQWFB3qckjXerH95bcT8o4Pjzcvur+nGfH2rxQfbG5hqaTTCJH2LaWnJ9
	 D6jBDl/gR0z29zMKCcVIwH6I5Cpg3SabzzROm0ozbEpU9RL6JjLIp2eSKIpN5P4BTEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wyaa3wqk;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15450606A325
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15450606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wyaa3wqk
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0213202fdso9385135ad.3
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 18:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041229; x=1797646029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NuZJoh6gPJU7X3CggRGdY8zasHTQLgTbOXiKwW6ZpA=;
        b=Wyaa3wqkeHyeYWxLN+moX4UNZJDP8FCSJT2z+TeASkBxQryDPNXxG3yjLnSmwcfowf
         3Wlkk++cQy9FxqRxw/+as5a3MWTJ9sMxovEtVy4iHvh6Ncwk39PAiXsHoA1Ix3miymWU
         jzPESbNKa5WjnnTWn/zpb6xLjFZKi6fxKVAWWQNTR5SBOkVguhvfshmESbgMROmHQHQV
         XPwwoTHxk5qfaOoBC83JKaq+KaUNy/Tj8z6nneQcSYLaY6//R7vbPoi2Di2IGeOhnMIp
         xF6OOSdlkUnzWP4PQWbxtTcFrI2zR3vb5jmSQ9cd4mMjVKZJngVxyw4WqA61pxi3Fbs8
         fsSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041229; x=1797646029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0NuZJoh6gPJU7X3CggRGdY8zasHTQLgTbOXiKwW6ZpA=;
        b=dPMhHTgNxElBoXPcFTmH8tKBlZwIwjFm+gdMalIla5snzmTEzpNcBi+NkzCWSt3/fO
         mop0vRzbcqfgBsmBSwCexPE6hXUGG6qNIj/6L+MJc8Swr/xv+q7XKeEtPSN0sc1i5rl9
         Vt5ve/uCdRjUMsxlgTHU6bXifF+Z9rmkLnsql4xqBrGzIpfuwHieZ2GXzBFeDYMXMoUi
         dNnFBYQIGlJTKwRv8Dig/m7Ng9PaFZQYSiUbPYomHqzS9dKnjFxPvWwd8Q5sNgnmx5Qq
         XA9WhLtn4omFCgPAICrXhHsMVoWnewYAnFhrLLm4T0mxb/hZNhvXNEAtjkgxwgb01sjt
         Jfkw==
X-Gm-Message-State: APuU4Z+qfbdt1D7jbXpOuIwN4o7jLMz3oZZnuQnVdJ9MxlC259yaB0hN
	OxZJzDpjLMIyEnwfNREVVje3XHg+ElkcFdUJBmt6swV7SqvmY3NOsbgg9I9AGA==
X-Gm-Gg: AZFdTZekPM2aKAIqntdweB4tTiaUxx5gMPxiWPN0vnt82Ne8jDEqBo1ALHTNIRJB3pD
	1qcrGcpzt2ZEdRvTVnFN4tp72xjPCxzst3khcinzKfbKG6q+WzN1RB9JBYQoyVdQfIEkECZ3Ctj
	dbUrcB4BUy8QxSD2k3vhqC+/zpzWLkBryk67yHhfmhyLfFIqFQ1FmK9jdjS+mzrqXtFu4YN+Zff
	++Kueh3yg29n1WWmKug/AIJHmrzTibnGdS4X/kcqy9Ml7cPZzTWpoLf8sqSYS39ZvZdG5SyLI0D
	KFKZfshA5fNak6qXGP0iy2DEVaQZWosc8oNLt0j1OwKBcPwd/RP5OjnVUAis4gysxggCM3n4PO9
	8zh/yC/mjuOfn7cXq/yYoKKz8b+FmfHd0lVVJSx8PH9G4DRlZOVcuD1u4LayqvLQ6+x4P9ojgnz
	OFI2jAlinKmfnZlANLhZa7plIV+g80i0Io/Jd4AUpvIkZmH9yEbnIcIv/roBLA7LKTBSztxq0Uk
	q+1Ql0RGS71xCCl7hEftT6/MTYavTqJ9tKFvTmijQyQefovJrggUYbI7qifdNGQyz/T6zOL41LU
	o6tq2RMV2QKUfnjVSCl0nRGmTI6EUebSMD42nYUIjv0GFSjhGk6mm9SDTL0vpAV0Ya6/KQiHu3R
	jcjR2WZVqqtbj6kGEfgc6khl+1ZGJO1tfm3ziPxOGgpo1iCVBNctStuHqRs7lHGL42kLp/gEuvv
	GZVOOkZdTT3zbIkBmWh3e/t1BOM+1eePms9h6Rrn3MUmvh7+3YGG3VuZlSAJH3
X-Received: by 2002:a17:902:ebc5:b0:2f0:429a:e3a8 with SMTP id d9443c01a7336-2f49f5ba8e4mr4061845ad.47.1797041229413;
        Fri, 11 Dec 2026 18:07:09 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm28989415ad.12.2026.12.11.18.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:07:09 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v1 3/5] watchdog: booke_wdt: tell the watchdog core about a running watchdog
Date: Fri, 11 Dec 2026 18:06:50 -0800
Message-ID: <20261212020652.777628-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212020652.777628-1-rosenp@gmail.com>
References: <20261212020652.777628-1-rosenp@gmail.com>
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

With booke_wdt_enabled=1 the driver starts the watchdog at boot, and a
bootloader or a previous kernel (kexec) can leave it running, but the
driver does not set WDOG_HW_RUNNING. The watchdog core then does not
ping it until userspace opens the device, and the board resets if that
takes longer than the timeout.

TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the
watchdog is armed. Set WDOG_HW_RUNNING in that case, so the core pings
the watchdog until it is opened.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 020f72b1d548..1594aca4e13e 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -255,6 +255,14 @@ static int __init booke_wdt_init(void)
 	if (booke_wdt_enabled)
 		booke_wdt_start(&booke_wdt_dev);
 
+	/*
+	 * TCR[WRC] cannot be cleared once set, so the watchdog is armed if it
+	 * was started above or before the kernel, e.g. by the bootloader or a
+	 * previous kernel. Let the watchdog core ping it until it is opened.
+	 */
+	if (mfspr(SPRN_TCR) & TCR_WRC_MASK)
+		set_bit(WDOG_HW_RUNNING, &booke_wdt_dev.status);
+
 	ret = watchdog_register_device(&booke_wdt_dev);
 
 	return ret;
-- 
2.56.1

