Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112339;
	b=sVU9nbkgjCsI0Veb2enUWSIToBXzilLTcoLYUBXZ3u7kWQ8aYZaeTXTIdk2L1ZePGyL/
	 2OzXBnijfVyCUGd7sdh02uCS2Zfs7w5sHDFiWYM9HluXYNQUwGeXWCj6S82AytHzcoWzq
	 lOHa40xtOR43+8xAAHY3yfoHSy2cny41pK538eLmccwx3tJ2zHkdax0AiQ410m5mDfsGf
	 J0g9B3UZXPrQA3yba/h29XH0yjwEpK7TjY4yli1x0fl0zCuzYXZdTZYHtDvWjtiLX7LOh
	 b+FkC2klfmuqswTLh4juQc9lkH6TFqc1FQG/rToJuw7qe9qU2AGB9mYpZ7FwC6xRndw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EtBqIv4P5WHM3qAdDvXCilZPyFpNXGbv/uBvS7cw/wU=;
	b=vyXedPPkLwCMDpSzKPWqvY7xnDDkHKh7QBELC/FeNDxskZyPmgahi8lhYV1AYkva6ZYi
	 JP38R4m1yEO+gi8l586X+x5j3yPo5PbC0zZZN3iuYVPGgJk3oYqrBv7ESuuSohzg4oTuq
	 a5t+79ricP8F3NAYfDIXigenvy1tETZ/rbE2sbG6a4amokBADy4PFSzIIUy3j5zjeBVWU
	 e5A7m2OrU2kD4GyZauRwfByuaBa+0g8HOynoFsn/VgqcJ9icImBSdVGHUJI1J6n0djIWc
	 hvdLlnq2RzCkHH4GtCflX6Je5wXIn1fU+MeC0vTN8qJePnhHGavnPbI8nt+0vWyJ5SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qI/EIKHH";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBDF606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 21:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qI/EIKHH
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1303067a91.2
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 13:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112339; x=1797717139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtBqIv4P5WHM3qAdDvXCilZPyFpNXGbv/uBvS7cw/wU=;
        b=qI/EIKHHxFKwBGKoFpTCr7n17QDa24H4+OXZ+urvMNaCcP2jd3ZBUwhjrpIADk3eNJ
         gHto04v95u8nubZRTIcUPF0C5o8Zt9iBbzlJAF1RxHUPh/ZfeGwNjRwpuMQFuIPJSkYb
         x/3EfbsMNEWcFoG6SzOLMdEg/U2ad3W4CsjCrgzNcWMLSUmS16Rv+LjHo5pYdtFAx7Pb
         /mG0SeKcj/WSfLzbzOda0hNANCAkCfbR/o4H3mgo/Dgi2ZQ9CRQaHkWqkjS3Sb9hdGlL
         Ztseoi2owlb73MUu/M+s7Vnmb5CNww/ertKmnQYwNMUf1ooX4urJKg2bz7mXN+Ryhpxd
         FqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112339; x=1797717139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EtBqIv4P5WHM3qAdDvXCilZPyFpNXGbv/uBvS7cw/wU=;
        b=0rqI1LZoPl5I4vUh++GrAIO2Kq5cD6SPcP7JSLumH4O25L7avwD6os4YrKbuazQB+I
         o9/aigDUz7JexBotZ8yz6cRUaG88KO4gigSGYsLhyiiPXO82lfTIuhdV3Xl1JJdUdhTi
         w0IbePq5Kq8WbMJLhtYW8PTeZ/f0fcIiDwggBx8J/gsxc/qCRrrKKbw8C+Nld2BEkgfD
         7kXx2N31oAW0lo83Z0tvgaykkEnA062eQS4AtdgCsJXVg1ItutnUL3PM7LouSnKKQfUO
         x4M3f7xKl0WhKXUHuOjv3xbpFMS+Rsm89mFtTe4SC/cBy9d8q3A+ClS12PZDztkhSiRY
         EeqA==
X-Gm-Message-State: AB4q+uGbZaa7dBbsZa1BpD3rNihOf4WcOaDH61GdW9aFJmTfZXwxR2Ii
	nVmU8RyR9DMdVy9kWbcQ56YmRWpV/tVzv1r8NjDMl88LcEGAYKVwGSUB
X-Gm-Gg: AZFdTZey+r8UAOjyFwwL4d4v7kgP9aKcCjOjw6M2QfyVlWGx/4eEwQ+b69sAn4nSFi7
	tMxrsFg/jlxGlZs6Br5BYKtucYmpWiGCOxj2Y2nPy3clKckcG91MFdwvKrooHMc+doiUfqwfqzG
	CTgvtC4YPatk8VPIG6Z4UA+HByf5rhejw4wmghP97jtn1ht2FUQA8LkWUbPuUWLV1ySD1GXPXcv
	dMMQjWYGJZ4mfQQvSRbGbAJi/yfR6Vndqza2ifMVKUdbuza6Z34g5BjwuHj8kCEEhFShpLCGMVP
	J2WQdv6qTO68A8bFi10wUiEiNDo7Y9oWdMv/bQTcyHlz7MtcGotk3/1NBlHsGFv/tLS9B30BQUg
	ALCB1lq8FuFFNhBVPwkiriowla57lXBU8RhpTpyeI+5ARcvxBFMx28NeUHrtIOgAq/OBU81qjQ7
	122W0Mv7O0rIjGsa0FqkYZxxKCa8UEBl7/n5z+gW7miPhnrHZrEl32x7lFNdXwPFFW9uO1mBca2
	TBtzAN0k0/Vyy5QhznWxrjajq0tlNpqcMvQ84RRoxtAc/zgrFbMJGcJHUELssu3akdCBdNipahA
	7PSVFwjKH0z3VsAkiknnArBapuBl96RIdxnRNCkeY2a2bAxkz2w1VHs7SlQeRYi47Oog7Nmmagv
	/CtRFNyzG/+E+mELJM8UXUnWL6hPd2jkuNFfBO3Pl4Z1e/grRcMfL/uj28Jzxr7bHEYaHFq8oPl
	pvyslvZfYSp/imkj5uGvpg3aUlRCbc9L4g67tqnfPfGIHx3CFioX/iU6eyP0b9
X-Received: by 2002:a17:90b:3ccf:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b8e9fe24b3mr1481153a91.21.1797112338806;
        Sat, 12 Dec 2026 13:52:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm9952327a91.8.2026.12.12.13.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:52:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v5 2/5] watchdog: booke_wdt: report resets forced by the watchdog
Date: Sat, 12 Dec 2026 13:52:01 -0800
Message-ID: <20261212215204.66788-3-rosenp@gmail.com>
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

TSR[WRS] records the type of reset the watchdog forced, but the driver
does not report it, so userspace cannot tell a watchdog reset from a
normal reboot. procd for example logs "Watchdog does not have CARDRESET
support".

The field is only cleared by software. A normal reset through DBCR0
leaves it alone, so on a Meraki MX60 (APM82181) TSR[WRS] still reported
a watchdog reset after two clean reboots.

Set WDIOF_CARDRESET in bootstatus when TSR[WRS] is set, and clear it.
TSR is per CPU, so check and clear it on every CPU. 64-bit Book3E clears
TSR in init_thread_book3e() before the driver can read it, so do not
claim WDIOF_CARDRESET there.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 993e811ff9d2..1c8861ebfc09 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -235,6 +235,21 @@ static struct watchdog_device booke_wdt_dev = {
 	.min_timeout = 1,
 };
 
+/*
+ * TSR[WRS] reports a reset forced by the watchdog. It is only cleared by
+ * software, so clear it to not report the same reset again after the next
+ * reboot.
+ */
+static void __booke_wdt_clear_reset(void *data)
+{
+	bool *reset = data;
+
+	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
+		mtspr(SPRN_TSR, TSR_WRS(3));
+		*reset = true;
+	}
+}
+
 static void __exit booke_wdt_exit(void)
 {
 	watchdog_unregister_device(&booke_wdt_dev);
@@ -246,6 +261,20 @@ static int __init booke_wdt_init(void)
 
 	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
+
+	/*
+	 * 64-bit Book3E clears TSR, and with it TSR[WRS], early during boot.
+	 * TSR is per CPU, so check all of them.
+	 */
+	if (!IS_ENABLED(CONFIG_PPC_BOOK3E_64)) {
+		bool reset = false;
+
+		booke_wdt_info.options |= WDIOF_CARDRESET;
+		on_each_cpu(__booke_wdt_clear_reset, &reset, 1);
+		if (reset)
+			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
+	}
+
 	booke_wdt_set_timeout(&booke_wdt_dev,
 			      period_to_sec(booke_wdt_period));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-- 
2.56.1

