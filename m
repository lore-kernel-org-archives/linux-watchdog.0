Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.0
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614591;
	b=ALSgwYrX8MAdT5A3z6aU8NfUYDmZa1ewpR2/e2+/B+tmk+Jc2dTAQ+NYsUBT15U1iucz
	 vmkbJikhZoxaJ7W9rMoodSVucMnPah9aFBWbOvq/a2MWYfS9d096SeneVTCRKH5h1y61B
	 cBLHjBIFHDCV+dJHuDUVGNUs3RqT4MQtTPp/ThQo3CBze5Kid8UFNowiCfcPprWtg0tIC
	 iHaGHRGON1PMfptJztlrsRrNJCvVICT2DARfknIy9G3BnF+Vc+GiXiPnK1ueiy9CtQC1j
	 2xlQe8Dg+3F1UjEGMzDoAKxzpLc86C7x1ktYdPDAUR8tE4jHMtOZ4zfm5j251AtnkgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CrvrjlhyFCj05A+aL6+8mRTHUxsZDIEgpIHeSKqluTU=;
	b=Dn25vCPOxMcFsXLifFOEEyYnN2Ad0NNO3a8UI/t97ACBd9o5TkqnZdOHfcps+Y6p1Mmp
	 v7dc34f18QSN7zKb6dNVLIzrgZF0fpubYd03Tfo9Fwz328fp4ULCRMTbfXpazro3X9FuA
	 ag+X3QaBD80xz2iFMODX2Ga13FnpIcnCT69SGfndv3IIx1LwU5VhF7N+jBrzgEwu+T8tk
	 N6Xz7QwSo0XFvYh66I6oIpU1Pe9m39G6TVNVX8ucJnn7HDQyiW6juKINI7bpYGA1iuQ1a
	 4uCCzaUtiR6+NK5ZqBJmG9uW3QMw1bAhAmXXBhSuF8iUHsKIWoSQiVkto+fMb9F8Mjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sy82xVb1;
	arc=none smtp.remote-ip=74.125.229.0
Received: from mail-dy2-f0.google.com (mail-dy2-f0.google.com [74.125.229.0])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FE2606A31D
	for <linux-watchdog@vger.kernel.org>; Mon,  7 Dec 2026 03:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sy82xVb1
Received: by mail-dy2-f0.google.com with SMTP id 5a478bee46e88-3117f9b9e64so325567eec.0
        for <linux-watchdog@vger.kernel.org>; Sun, 06 Dec 2026 19:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796614591; x=1797219391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CrvrjlhyFCj05A+aL6+8mRTHUxsZDIEgpIHeSKqluTU=;
        b=sy82xVb1z6oIqWdLmzbKNid8Y30mGoeTIf1mrF2En4T78RK1MPJzQWLvdh0yFNUa8b
         KxnKY5l9DdfZY6UerJstAew8hrgZXSYIBwcCj54ipNf26sWIImLIPyYoBPNxcF8QcJCN
         /ZR/6EtEjjq7nGysdH4wPS+V3MlU53R1SnnKauunXAXZ/bZxlObEZ9wwmI969/gPg6G7
         ixB6vA/YH4CJJXGzTPM5w8a/z0o7TznIUSxQsltcER/J9IrQSdpybOPPjQo/tRffXGLo
         wjcBMs5hdRDTXpOHJMAOiPg6XkgsoHYqXAK6UGIQmsOXmkSSFvIi3h/fvggmCDESQjH7
         7UUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614591; x=1797219391;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CrvrjlhyFCj05A+aL6+8mRTHUxsZDIEgpIHeSKqluTU=;
        b=Kpw6K1Sc5nNFfK04+LXOfBOavgL4OR7vlHSjL7tY2+wCsWyX3z7ieqrCsHBjKwETmx
         U/vaIqcl0w9rQuy9EoqE6eOjumFdUeEOnLKAUKoLvawhZMWYUsVh0TEUr5RxgK85FwtA
         VKEgh8lNHhIV3dmOF6UnsHtRP4JVB9xELs3sSnUjptAZdT0PCc0aGYTRlXi1IoUL7eB7
         1BvF8FOvPevwYSfUsd+mXDuKrYHZYpuuyRSU57mUfGlyLKVunnJLDMaT7Ou5cHu04UWb
         8I6HQJV6EhWJu7Pks1eFoTdc9eW44hbj5whIXqYZzeshNrSE03O+TxqzzXjpnsapeCTk
         fnAQ==
X-Gm-Message-State: AB4q+uHp42PJ79cCAYdNFeJcLxwkYuwZgLzjJflKcCge90MqmDnn5wO+
	F4TOlVGNPyLkfVAUFQf4sAApAw17oHbSaCvk1NZT4vWvXzo9VWLgayDxR5cviwks
X-Gm-Gg: AZFdTZdKkhNbC5LPY5WKgOmf39L8pqIkr9zOQc58plZEmzWEKLtQeyIvtyYKl8GrFn2
	w4VsWpBYgJoFuG+6tQrauAryatwh8tOCwr3xRHxIY3HITp3RbQIQWcwD4qthmFDHuZ4vNkzIrT4
	uL1tI+5Da63SYa8WjMlarYjAA2SIsLovwC/8oQO7Xhin9QDLI1aRBUjvjz8UmP6tlJjr0EgXmoQ
	P1ulGTHrO7RfYuORQ4/LIKlHYkXlw7iuLFzJPuLU6lYdtNeXrcW7AQWmX32KSFDy3J1OexR2SaT
	7TWatDuyqxUR5F96Z31agOemBkCjkbuIYAy6hAvI+TBWMsiFoRSHDnj/AoANvysKiMFryKFlJjG
	WZVdaCQ4BRHNvKVwlYCjQUYXOY7EfNRLG2D/r3eyn5I6x0icmKLpLvGfe4JbXlNB6zs/5js2jiV
	6R3MOgNeI0O4KA8D9JSo4S/3hM5+GWhwZWlTVtAd4P/F8hocY1cv+GGsUMvrk5FAOPH6d3xoNpU
	md2jDOhRHQjKyJ7Mvb5bWPJUYI0BhqbBnIpq+mj82qR7+whyRgvizvVuWDPl4/JgQ4LzaCAb+5F
	FUhPLXrt+UqdmTRtiLXoccQnZuaNaOJwkVBG4uvg2F10pfUUH61IXeIEXdWRgrpxyBsBL0w4FY+
	RjsUSzp/5BjDqCPJKnh/LgnOwyF0grASTRDUtI9+PsVLC9D2wuGtEEoAVeg/NOyLGA88HkLyqSu
	aKmosiPpw2l6EEypjOKrc=
X-Received: by 2002:a05:7300:d406:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-38751fc2709mr9377885eec.2.1796614590582;
        Sun, 06 Dec 2026 19:36:30 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm38839210eec.28.2026.12.06.19.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:36:29 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH] watchdog: sp805_wdt: replace GPLv2 license header with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 19:36:26 -0800
Message-ID: <20261207033627.20742-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

drivers/watchdog/sp805_wdt.c contains GPLv2 boilerplate text in its
header comment. Replace this text with an SPDX-License-Identifier
comment. Also take the opportunity to remove the (outdated) file path
from the header, which is bad form.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/watchdog/sp805_wdt.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/watchdog/sp805_wdt.c b/drivers/watchdog/sp805_wdt.c
index 4e4febc52853..c1504b84c3fe 100644
--- a/drivers/watchdog/sp805_wdt.c
+++ b/drivers/watchdog/sp805_wdt.c
@@ -1,15 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0+
 /*
- * drivers/char/watchdog/sp805-wdt.c
- *
  * Watchdog driver for ARM SP805 watchdog module
  *
  * Copyright (C) 2010 ST Microelectronics
  * Viresh Kumar <vireshk@kernel.org>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2 or later. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/device.h>
-- 
2.43.0

