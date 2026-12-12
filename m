Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068942;
	b=i2Wgbf7b+teNuiEBGOAocrGnzCscF4qlsqzrr4INZRBKw4SYQig5TvP/dE2G+y8hViY7
	 DxDv7IoPCYAhVtfnTsc+fXl/5b6Ayk2oGwHvRnI7BA2GgEeD3A7Nh+DQV795XNSDb9lu0
	 JaFm3CKJ3KHaoAY5zZZ50obRYj4AF2fLi+wWe0/dERVyd+LexMoqa4AHtFv9DMyrqa6xd
	 U+5sbbjfZy+bfkIjOtdf4Sd3oglSWC2/LJgEVrQoACfkhIiklhYZtxqhXoWtBYUpnkZa8
	 ByD9+vw5TEqSp5b3PwBD3BdDJ6yJqlkJRYzMMwuDWiEWUccaBAc2Gw6NJDw1Vwm+aKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A35MZC3BR0vjmuC86Dlf+DSFF+KcbStSk9gzMtCKeBY=;
	b=TVJGsP28kCc9qEPAcC6d/xyvlhxgmjyrQtZFBXG+lw0NW0IE+/EJ8XQcydy2RIrrZzUn
	 X1ljujjJXJ4vYv6MmI1BmzbbbCKUZnOO0ZxaF9aC+NoBZj46sd5JDAjKj5fDDZgaOkGDt
	 +5q61XFvG1QYtVDq57vbEbGc7LdZ8FYju9K6JJ+ilx/A/L7u7zyODzqTQMeqlbsEPEVYX
	 pCNcd2go3ZF6XQATznklPvubCT69p/nfGjeAhqZPh2HpGqKmvW3IuebbTXfoFqzdYditz
	 o3uLtDrTu9MXeHxHmrg+ylFf2Z2ri0LuMUQI667JpLzeT3I8WxoQwOwxNEISJElpapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAU0fOFf;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663E8606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 09:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 663E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAU0fOFf
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e8f515955eso738101b3a.1
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 01:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797068942; x=1797673742; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A35MZC3BR0vjmuC86Dlf+DSFF+KcbStSk9gzMtCKeBY=;
        b=FAU0fOFfj6exmRFG3okTP4W59hygLzqtavxsFXdiVLwXJt7BymWtDB70gLLd+i1xjU
         1p0XvW2N1REqfwgkWOxiGJj6wWCYbaNs3rCBf07bouzJq7d7GOUde8D9SlmcoIsR3105
         J8ddQqbpIM19L7wMBwpxHQ64vkvqyo4r1+yxeG4psHAMnXGr8dJON0Hh6zGVhfhphVme
         riQbDo5cT/CNUZh3UQlQs3IC3GSkeBmq176rLS5qgPgpq0WvvvJzXJ2cdkO/4TdppQ+Q
         A2rJmd4+WZksaubHe6fGaM4GD6CDR8hOomaOH248AMCUY7vCG7NLG1a8EbH4o5UtbP7i
         AlSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068942; x=1797673742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A35MZC3BR0vjmuC86Dlf+DSFF+KcbStSk9gzMtCKeBY=;
        b=lK7ui5ah96Sdbcg3yoB+e0Oe9Jvm1Loik17CS6I3U1bWscf5ZnibmOqZNj0lOGEDt1
         GxAyu+sNYXX3k5VeWOHZj8mLKNqaAJREeCUbmtp1BNdUxN4HyH6ZisMAljGPOd/LIc/C
         XrJdX20hMKBWN3EFZx9KwZ3zl7gU4kXAZpBdfJdG8j4d7L+Ly+4PnhN1AWwBsxPlNuMn
         +N1+e7wJ0JBi78BJh3WRvRJaPadvVdGpmD4xS65dnj4Ig28vL+8GUOKQNQVl3vtjf1mt
         x8FJq7qEpBCj5HmmXtYaUpDuy810ajIUwoJMRy7QPP080ifEiZFmtgrTXbJeXy2CPjWP
         xkfg==
X-Forwarded-Encrypted: i=1; AL+hErGt/tY9JR5CqlUJHiaL2FvaypVBh2P57/G8PM9v0yomU4WKAjpl2QXeRhwpSa23GsTouXgGuEvoSv5Jf+n6UQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+uiCSM3SdFtWiPyvVU+efEAgeafmRcRiJVSAeOJIeSwvFKt9T
	BIMICLgqK87DwJUJHQ3bECS5hoGZLN71PLjFxVY/CfAQhbEt2iiubrMUdL4bSA==
X-Gm-Gg: AZFdTZcePl5v35yvqgUMeajat+bq4ANAMQj5gqontXx/XhSLNrII9wMKvi8ozA0YGYv
	ZINwqMF9t+S1PlfsPDCl408m+qjX3/WURLrzxDzFq1tbeROCcsfIlLrQGMPQX0095OtXBU/aV72
	TNpiptSz/fxjPV337Rd+hkgzROIEoMjZtAgmEPje3BfC+KCCHgtGgt3Zc2WmcCu8SYJNz2221x+
	QXc6F8K38aGEQXdabpLki1ZrqbHktfutXgkjvsbMn19vI2ta8ror8g7/AoF4AC6cFxn2hEOl+K1
	vKIkhK1+BH83Dt0mTtGX/oGAl7kTiXuil4L4D8U+4oienUONI0EKXK+44mz0AGcMN7H0/13WU5g
	3GLluhnp+reA3e6qGBjMUDuD/hBOCM9f9oPfhLpDhyLU98ngj9JOW70UosUcODqguJmdGHAwFsO
	hoXOZxPRtE//jCxL2CKdlYMhoeRMcPmT6ZJ+Jk4BdiLUz9H4tz8Z5uGpUgqYg1ATEreWHG1rg3p
	HK9Xg4/HspBKbFhgCFVyJYoGuw4cRbgUaRVftfsXXvpZNxMqRG3Tx2RDlzMAhX0Rk/FxAOxt4p7
	RgSKQ/wwJxp01EIywIITUMgCYSmyTsQ0kj4KGWGqk3uC5u1x09UAXEA777OE9pikrvx54it4Gy9
	X0xlouNid/06/uTSS/ah2nEZ0bzvoV3WjMHyaRvt3f6B2mbJHuflDwNDHRy6KCoxolncdXaQWI3
	rxUp1IH8t2qupEfwJi5hu0nUb8XOboGJ+H67WtLg3Sc8BGOcy8p6m2u0GcFSo=
X-Received: by 2002:a17:90b:394c:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b8e0680827mr926141a91.32.1797068941752;
        Sat, 12 Dec 2026 01:49:01 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm7636075a91.16.2026.12.12.01.49.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:49:01 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 2/6] watchdog: booke_wdt: report resets forced by the watchdog
Date: Sat, 12 Dec 2026 01:48:41 -0800
Message-ID: <20261212094845.605218-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212094845.605218-1-rosenp@gmail.com>
References: <20261212094845.605218-1-rosenp@gmail.com>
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
index 993e811ff9d2..3565e7d55427 100644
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
+	unsigned long *reset = data;
+
+	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
+		mtspr(SPRN_TSR, TSR_WRS(3));
+		set_bit(0, reset);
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
+		unsigned long reset = 0;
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

