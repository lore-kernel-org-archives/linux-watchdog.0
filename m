Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112344;
	b=5tVRZI8jubk2IqwTC4BqlD9E41kkrq5R4C51N9ObkNT1LWSt/elExy7UZ+4Ef0FT2eYK
	 C4mvZTvQKuWPik6R8qFcobrcg4zWSXLea8wEtk5tyCfTaXAJA8kMD7tt9ecInKZGMOb1Q
	 zD2VNkN7M4z0wnqGS5hLzEFH4VkXNTtElrUZiKFJUpgpXvZKBB7bSIpQPNrjR1HKpZwvd
	 Mq9kHtQwxatQruPEmGULmyCKsrolrcOcLhs489OEXsakIQk+Kgk8EfvO8hJViJgf986Ns
	 sPN/qde4nvDwk12W6a3eFuc350PpIRhPrK27Ec/uCKw6CSZKVL9dZWSSkgtxYNte2cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sbd5At5HAFydgxk1o934Z9xezB7x6ZOfJ9RyrDDl5SA=;
	b=pxIluiKdAyOsBYoyTEjPvXTE8njBywiS/zK84njPG8KqeFhSlTlKdrsgFEzfVDEZTQLP
	 OKCOyM8MHwL09YK49Mi+LLJ3kvxRKEdQHzVK9OmJT6o3sFFdbFg3h4GKIc3tRdB7ip/TG
	 3/niGXt9hH+VFSdG1NgJBKF6/M9IVfmdiZcmyyFmMbFY0aPLAmWyr7Suq0NrmAengBTl7
	 oiSUc6rdMN73Q0vjBNvUIRPGzRelIEs3wFDgCuW6DE4Sn93cMuJPsKb9cXG1fYsIkQU1A
	 KtClLyrPEp2REzx2ZhrOatFQgZHd2Hbjot/+Te/g1M8hpmAcUANyxdhaY/V6xQrpApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbcSnKKn;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE83D606A33C
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 21:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE83D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbcSnKKn
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so198514b3a.3
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 13:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112343; x=1797717143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sbd5At5HAFydgxk1o934Z9xezB7x6ZOfJ9RyrDDl5SA=;
        b=xbcSnKKnE3AqgpN+TzmKPhfNIq7+ADaPhTkKIiAR29c/SCucQd9jGl94D9N9+/NlJs
         m9uh/sHfiFngTxIPWGtI6HuxutE2SlCNXbZ0C5GKW37PvSgpmVBE/ePYzYjUGVLlus1f
         zBiq2nuRVyr/+tR6g3Qvq3JvdG6oX4O7xgoekarzhiyVW6BuyrcMDFGnaWJswmF+B6Cn
         Et4g0aEsqw7FNeRH9glS99Ntxyuds3rH+ZVw8Qwo7QPGZJNCoKVMBPwYd8WhcRdWuJ2O
         pudahIAYXxvO7aLoCaPQJfKm9+bHLpREzwpuOYCP9pXJ+TtPy4yxKWMyu5+AjsSkl9qu
         iKvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112343; x=1797717143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sbd5At5HAFydgxk1o934Z9xezB7x6ZOfJ9RyrDDl5SA=;
        b=UiRGEXiWqLBvpLP97+74Uu4HaCZ0zDMyeH5vMvA2mqDymr+u83YUuhMBh5uJlPD6Rs
         wf8u2wc2Sw5HLTJ71B4Hd5clICfUqKOkLVk/eeNC+cVmcztjqaI96EEM8KyQwogcfWWl
         PSwlJ6ZFsrDxevOd3k1pQlvN/B3GwD4yeUl9s+9NWndm/Fsn06Fm6ZeK8CeLXesxZAl7
         tRHHAJD1jJCGwmVMeuBonnPygZNeg74PpTOMwfOL+ZQ3EzEhZKrUDk9xyDZI9GdXKS4u
         nRFLWT1geUMXgnNU2DHvRicpQJ0Dc7p7W25RyXJwp2wNWvnArVGetAScuvZB9LjWXiI4
         V+7A==
X-Gm-Message-State: AB4q+uF4QvY4AVHlVKR85WvQ7VLsm2QDCi9dvn8Nh+tIhY0OTdxmo+nt
	g3eVaZH7TyOcs8VnxZo4OvEBvZf2z5Md9tjAaIBvG7LupRlf6QI54THQ
X-Gm-Gg: AZFdTZccFsUlqI8PhPWtACE8B3jTg46bODFx1W9rgxyDvW7Jd24U9ZQJjM9OCB0uktn
	v2rslakAL5L52FCuC6KSNrMgenvS7/cYZod1jXKdne0K+ypTAXemoSFh30pVec07DV1P8B5DyIp
	ikNuIHv+FM9t5A5Mz1gONuSU8hmHcA5dybXxVdlPW1+ZtYcTE+mUr7zbuSSeIFsi9qZR2Fe/1ts
	Txv60CNbTI3Z79XCN/uQueg7cJdlfskwpz3+Ki/XG0RJvx1e7HCusaUyMrZeFVZ4LFWtCAX3umd
	UGQd6PkSKvdXGCUUxpg1tXSl9WTTpenTYlnbsUYvgcD1E6Vp38p1MAKJQd7i3of9C+jq4VS18dX
	zv2wl1u/QNyDW4OSSZ/fMN4U3hoOHsvhROrjeyZsbRDukrNEp9bVjUato8wjoeMRO5+5r/HGXqo
	4YMl4xJwX3KHpYLPOS6sxprZ1rDKqyRCvhTq5mLsu+9vkfNC9nWeWXCVbAMFItnk+eC8f6QR704
	5lmgNSyDD3pMtzQE0gaPyU1kxj3qNk0bJCYgoaSWYuPoye1/K1TDojqKTQtlW+5Qk0RSZUOuf+d
	6lMTAJZjsrcQUUNR1hMow1yV0fAapuHLIn2MS816Y2NjGpU+03TlIskIP5F8dvqXOSetP4/yjnz
	OKKc4PI526u3EDnj1ceVDnAsElrdEqCI9nltEuT/ET0MJZbfKkzyY7qrc9TEOifZru0rco1YA9P
	gTjwCABh5FKx/p6KKzut/E0YOwNf8+3hc55+a8quh4p7DrXyIxmp4EGTlIpvM=
X-Received: by 2002:a17:90b:2f8b:b0:3ac:8897:7ba5 with SMTP id 98e67ed59e1d1-3b8ea0260b4mr1316964a91.59.1797112343040;
        Sat, 12 Dec 2026 13:52:23 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm9952327a91.8.2026.12.12.13.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:52:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v5 5/5] watchdog: booke_wdt: drop stale header line, load message and alias
Date: Sat, 12 Dec 2026 13:52:04 -0800
Message-ID: <20261212215204.66788-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212215204.66788-1-rosenp@gmail.com>
References: <20261212215204.66788-1-rosenp@gmail.com>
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

The maintainer named at the top of the file has not maintained the
driver for years, the "driver loaded" message says nothing the driver
being registered does not, and the MODULE_ALIAS() only repeats the
module name.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 86ad474bb4f4..fb25d9738e01 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -3,7 +3,6 @@
  * Watchdog timer for PowerPC Book-E systems
  *
  * Author: Matthew McClintock
- * Maintainer: Kumar Gala <galak@kernel.crashing.org>
  *
  * Copyright 2005, 2008, 2010-2011 Freescale Semiconductor Inc.
  */
@@ -307,7 +306,6 @@ static int __init booke_wdt_init(void)
 	bool running = false;
 	int ret = 0;
 
-	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
 
 	/*
@@ -355,6 +353,5 @@ static int __init booke_wdt_init(void)
 module_init(booke_wdt_init);
 module_exit(booke_wdt_exit);
 
-MODULE_ALIAS("booke_wdt");
 MODULE_DESCRIPTION("PowerPC Book-E watchdog driver");
 MODULE_LICENSE("GPL");
-- 
2.56.1

