Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041229;
	b=RNc0nKgpgvnC3gc9GC7pkubF1JnhVsgkT70j81FD3dD5iOkpAaZGbpRmYUZOE90lUFg0
	 z9/1ZIKiL9c1+z9wCQ0BYge5QTe0XxW/UMZOt3d/p6oowhNEyLYq7fhriaU2eLzZgdp4h
	 ldjevKyLWTuu+AarEo93rWHnIDxZbYkKCvN/MldbMEpeT5akifDy1eoeu7e5XGiosp9Xy
	 OljR6NlPxumgbhE54tYrgUEiB5Bjs1BZYPOcx3Cd9ckaZA5f8R1LAFwJsxi7SyoxwbAQ9
	 EWBzSu1H0IMlWscYGjHIxlorRppHJgYoNnQbI6MKplVCFPGtXQ6PThVkJjvYiFqXsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FzOVTd5iqPhD1F1LhXKYOoAw+5biaDcVVGAKHV12EZI=;
	b=DeO0bB5GO3LrBpDiH+w+pEzZr6QL09pb+eihQPm3UoOTHbG8b6pJeUeC8shMRsF7N3e5
	 MBqw6PIHkIB66i3toEVuis4/mBWE3b9vEe6YJ/YEFA+sfEey5iOXfgjIcS0vrRCfeaLBA
	 FiWsSK6eKvifVFIJHahQi95YJajGv7CsHpEvIUvX6+pFLjLR46sieZWhz3iZDCe51AmaA
	 u0c0v7phBwybixYJ8AX1eMoMPX50NDEQKvBzMjeOErx7LRiijPrDpeQVqznZSYVWDl7R7
	 whm7ucOM5IiMOIil0GEQt8MzE/b8EXaNS2Xy3vwfqo48bqNaW2ojTCKG27xQJQRmBFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QA8bMAJr;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB2B606A325
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB2B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QA8bMAJr
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f07a960666so14276465ad.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 18:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041228; x=1797646028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FzOVTd5iqPhD1F1LhXKYOoAw+5biaDcVVGAKHV12EZI=;
        b=QA8bMAJrUM2PFaHMAVmnd/Vvwv5T99P04FP2hTVc7cIidjvKRFzFDJC33v/wjvhPIA
         YFtTcwG0oiMFwKNv3Ufy1mz0/CkE3aZUul4HellLh9LmHNg7cL81AtS1b+sj3QR+TmTm
         6xif3nkuRcfhVsvQExaERl/PvrloyrL6Wd0dkskn90M7AeZkhI+fPmAwbv5CONtRUq8z
         0crEjqMzhOPp4OGMlTvxLmuG8Qsp1heAJAAuCNiX3vL2iODfm/mTmLwzs2VakQFggRQX
         pA75qwUxJsXhVCoM4S0R7yHa/whPmma8xOVxXWqHdJJqBEmO+id+k7yKscrU0riQjQnj
         1EzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041228; x=1797646028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FzOVTd5iqPhD1F1LhXKYOoAw+5biaDcVVGAKHV12EZI=;
        b=TtNnhdNFcxKec0mReM3ShpV2kfibh3dxtsTcfy64vZROrPVLx5Hexs3IL/gnJ50V75
         7BEr24gor54VlB0xgpaz3kwpGBKno2C6Kwi9bWe8pAIMB3dKe8D+dP8z3SrSQac4k6hC
         RQ38Mp546OC3eIrTXnBkZki00F79UD5WIvCdp6xlss10CQ8b9ZCRJwK+sGArhWynPzsL
         XdNvk5DJjkwIFLYNkadBWk6Xp63bRF9Gub8MUxtWnflTXWygxedNj5CKJrCKek7UBYNp
         P4xR7YZIO2taqbVmHDWa5Qlj4KImxgMh2lXTo9xuMIHf1UYfvDxpB4Wgx1V0lYJAMtZH
         9FdA==
X-Gm-Message-State: AB4q+uHsrtSXbIrWRRawLiGdTJmc2ozJubnG+u0CitxQwCSBK0+s411b
	LaMpBe5D13x5zmaZ1MNpifiMrBQnK1+JrwULzOSjuRQ1ATfK12irgn8Z
X-Gm-Gg: AZFdTZdAx6rM78kKl+LEn7sYMzp+/ry+insDvjYQnyW0TBvM2MvPaMZ3zrKwcq0d18B
	3tIHc96V86/SNeVoy6jfRhUb1KSp1If4WS9hbqQTmEe/jQstCE90Y27dP6wjZDv7zMUbnsQCteK
	stdtH19ca0KYfqMf0KZeKx0MAW2n025BY+jgG72Rmkv5wHugZaL9/46ErB5mUjt8XG6iCxXC8EJ
	pP1TunhqflZPBifZiAxurmKWD+fBbbS8UdOmC9MuLZIOhnnwTPTxWCQMxpQLQCZcDs79uBGF1TL
	ovu2qxPRLhG7MmmYTp4nA7xJnuACXXv/jByHbEidcA9lCVDkmfM/zUJbrfjgn2A0kioCFX82YQ6
	bW/lMSswoh/apHIxugpU4PsbIDvCHyb2adwhWeO3hJZSSQkthGYbr10VK/NRVTqiXBwMhZo9XJf
	wa7OdCWUn2PKOWc9UUFwbmQPpSAVlYKM/vFPFrGla8BoxyO/y0hfxpEaWiO4dZHO67hOcM0DlcJ
	HDVZ7/Gd5vKZTXxEFaHkYgZv4X4hZy+fDvb6ibLolMRFSSEEYoFJREzmbzE/uQaVOr4mLIg0X13
	HVYDDjQJB+LuKkmXhbUp/5/nbsqL0gs9D9S1GSI0fuOjo6oXEooCaizYhF8eCeXZ8+tCLreSHY1
	E6U+s0QMZXdv027dC4ataXzrv9AoFyx0Sn+mkoUkpgA57AcriFq0l9qS5ayEfZcuwueIbi+Ze97
	Ov+6nxuMJTEcQ9onCTF28moFYoaWdaTQ2ZSC8aLDTmZu/kVW/aaZyhKJ5m59l3fD6gTaj1r35qX
	i8CgFqr
X-Received: by 2002:a17:903:1905:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f47bb229d7mr41517405ad.61.1797041228460;
        Fri, 11 Dec 2026 18:07:08 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm28989415ad.12.2026.12.11.18.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:07:08 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v1 2/5] watchdog: booke_wdt: report resets forced by the watchdog
Date: Fri, 11 Dec 2026 18:06:49 -0800
Message-ID: <20261212020652.777628-3-rosenp@gmail.com>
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

TSR[WRS] records the type of reset the watchdog forced, but the driver
does not report it, so userspace cannot tell a watchdog reset from a
normal reboot. procd for example logs "Watchdog does not have CARDRESET
support".

The field is only cleared by software. A normal reset through DBCR0
leaves it alone, so on a Meraki MX60 (APM82181) TSR[WRS] still reported
a watchdog reset after two clean reboots.

Set WDIOF_CARDRESET in bootstatus when TSR[WRS] is set, and clear it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index b3e889b6c959..020f72b1d548 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -208,7 +208,7 @@ static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 }
 
 static struct watchdog_info booke_wdt_info __ro_after_init = {
-	.options = WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING,
+	.options = WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING | WDIOF_CARDRESET,
 	.identity = "PowerPC Book-E Watchdog",
 };
 
@@ -237,6 +237,17 @@ static int __init booke_wdt_init(void)
 
 	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
+
+	/*
+	 * TSR[WRS] reports a reset forced by the watchdog. It is only cleared
+	 * by software, so clear it to not report the same reset again after
+	 * the next reboot.
+	 */
+	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
+		booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
+		mtspr(SPRN_TSR, TSR_WRS(3));
+	}
+
 	booke_wdt_set_timeout(&booke_wdt_dev,
 			      period_to_sec(booke_wdt_period));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-- 
2.56.1

