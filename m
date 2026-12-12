Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046436;
	b=wHyS9QZNpCoWbmEXKsFaJ1e2QoIjOHT3gFRypkdM9j7SxjRjIC6u973D00X0tUItCqMu
	 F4J7DkwkkAUG+db5pvwkOw9KWVUvAON3G3DvfR7UX0kxZh3cX/OhUD4DUnxZYqRCw6i+c
	 ll2SYZWsGeh4O83w/4njb4d1VohHLsszzpLovmyrmcfnN6IFhn4Aqp1+vu7nKZtClaeDD
	 m5+aVhzHkB8MdsZK8jag6SCJeLm8wAlwp6u+zoTgs7nqiMmMqVIclx/GNK8OiuXk97u1I
	 5+3rtxXALg9G7n2lVZFenM8iWOntpmj48Jl6vIh59bwj6wjWPeJ5cJQZGHs+Do+589g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UVpNUtZzd48c/4mLQiWBvUwjA6L547aLlu/W8VvMlvE=;
	b=SOmry4YeVjqqS2JwpCESNQK+oFq7sLyVkPgPtbEyZyYUY9MybE17+NYMFQFlEBrAYTwG
	 mSi6drppebZWB/IsM3XPSObiU60H5TpUEVHOEOKsTrQdufUpEhGQNb40TBhsqxMcbetVC
	 p5Erwv60ok+pU/KS++Xs3TzEA4yM5ifQr1EKFfi11zV60L22QG0o/gk/u/wC5Vm6tzmJy
	 //gz5kttS6SsTwsYVQtpzsNQPDDvAeLNiNN+3w2yyVWxshPCUDs7gss8m1cs9lSWliGsU
	 lnNRPOQccNo2e0J/iOQQDpquGmGQnDKZVwXAEXWo3srBxjl9LY3o52rczNkox4QgKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iOJ7+eeC;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00B6606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 03:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iOJ7+eeC
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05b465cd1so9772365ad.3
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 19:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046435; x=1797651235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVpNUtZzd48c/4mLQiWBvUwjA6L547aLlu/W8VvMlvE=;
        b=iOJ7+eeCjBIEwiNhQX5uVnRZEL6sCOhfZsxXVUl++EWEL1hiVqrJiMHavCDo4RrNW5
         ocBgQea49NqCwMSCnyBaMUGrtDKYAv4DLYpBVhLGe/pKTC5aFmuUWvz97JVy5aF93fDB
         /+t0ol0/IKH87UBvGgJWSTQ9mixNf5Vg6EaPwAkLzrFYqmgyZ97yLPh0VcPrzgYfSbpe
         IBEtPBKANMIemH2G21EIATO1QjdeDMZHMpCRdhEverpJ/hygb5vI5bpqwz/OkyL6wjUP
         bcUaIdAZHJoSslx9t+a+dYDlW4VsfDsbyW33bwrxLLregkciYI6KvP1lXWb/wnsEsbMz
         OFsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046435; x=1797651235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UVpNUtZzd48c/4mLQiWBvUwjA6L547aLlu/W8VvMlvE=;
        b=gVZFG7J2Q+wm6Jd0kMKVkvM9ESa9ykAsHFD1w+M9uKzTW/Aio94ZHl3e7ksabH5svi
         SWjSbKQdJD4wMCFZpNvExYIH4dCIjeLdf6IXu8QSzjbarynzGsCjh1Dw2IoKU8+FU7+9
         ooWfe/yLUfOdxVYZaJJYJIA4NlbHvz/fiHaE7h/Jz0fji3wU0Uo4KBlKAgNmeCjKB1Sv
         R8s0nRA2xApgR85AI4V3E19d+Zs/xG/apixaMHq/OEOJADQ/VF859uW9/fsw6cEBxTZM
         0By4X4Y1s80PFI/mWem7lzu49/lPj84b/KB431Nenzp4C7sE6ghoIDkHCZZjl0Yhw8VJ
         BQOQ==
X-Forwarded-Encrypted: i=1; AL+hErFdzmtXiVdUJDI6o9nUJN52eD5v/zBOO/6k4rrYdr1QETZgT1h9PIYwQDuISc21f00Ez0fbcusc+Uc5LJHAqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMn+vPASfiwAkiGO+sU3iwHr5qiF5zEY3FejKY3vtzczdhjYk4
	ZVub6fmTWVf21lT7NSzlg+MkKKZtTaXbkBOAqgGeri0gyJH8aBBTQtQB
X-Gm-Gg: AZFdTZepG54IAg99u+tmd/F8hUj7rdd3JVJa0NTZVQFcMAJwwCsIm3IlFk9uAlJy9Ny
	+nHRm9rvZZst2tnWi0wcfE/5loOWuHX0w+ojWr1obsrASqoFgNKSrfvgo4nugBvZZHVLmjgLe5v
	cdV1DyC4CILkyf79YWE6jxRm0z1v2jLmlTqgMHVRX7AOe7XzEpk/Dn/KWrn5BsdUopYh5rBC7KU
	PmJjDd3sd11nDD9NZBkLc+//O6UB/lR2UwX58ooKYnTZWHYj93VLHygAZfdv91uSMium4fIMwWK
	wyAQ/cPeQLB1+zFX1gltxqhD5aY1pFFc42kHoUYLWVHLepgKMr6Bu+aSfMHMJ2HrBYc0NQQCJ0R
	0R9pXgfw58RJbx1f1lNcwf7quybyTTNmSmv4bPuNdKHAoKozDcv3/AyXNhqYQDhJUGFjJc3vv3P
	2fRuyQceZLAaIZfHbr78n/hw9h/mGji/HKLmpRvGcSVaYfC3Y1WB1hH0r0uk+UP1uqHYx6/eUH+
	yENoV9jxcBEv9DKsfPSv0p62mYGZxrlwstmqU/WIe0VQrzfE5iFdp0VSYJSlBzExxh1rhkn4PWB
	UVDYa/2SUgJCRvrv+zLscnZyH08TGJs1bN7Gr4oK2aHfstQAZEHZFyOR11qmDziI14mRzubli7T
	3A6HYBiIKLvUkznzEgFgz4dXGzHSqDuWYASePjeTRMEDexaWdaWrM9PT2bxnROp5nuBImqtaQmP
	HeTPeSw1G2UUgb0VNrkUX2PEE0yTZ80FwaQDOZWVnG4aFUZDoBa53KbTLHnpM=
X-Received: by 2002:a17:903:2acb:b0:2df:9655:fe24 with SMTP id d9443c01a7336-2f49f53c112mr4115165ad.30.1797046435226;
        Fri, 11 Dec 2026 19:33:55 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm29707945ad.40.2026.12.11.19.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:33:54 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 2/6] watchdog: booke_wdt: report resets forced by the watchdog
Date: Fri, 11 Dec 2026 19:33:42 -0800
Message-ID: <20261212033346.1029423-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212033346.1029423-1-rosenp@gmail.com>
References: <20261212033346.1029423-1-rosenp@gmail.com>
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
index e47427f35f67..d4841c6a9162 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -228,6 +228,21 @@ static struct watchdog_device booke_wdt_dev = {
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
@@ -239,6 +254,20 @@ static int __init booke_wdt_init(void)
 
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

