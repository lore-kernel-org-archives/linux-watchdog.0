Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046439;
	b=v+0Qwmh65LR7qE8Re2jO6UfDFl4Rv2DDAODmFNLgscOyPsTly8ZQQGFA7HLTOsdvqGVG
	 GBFohPmknyV2m9cBSXxm6Ikq0mk8bOMOjrFVMcGbPvz7FTaSjWPqEogiiI3PK8PGVctuG
	 seZEQDqHjacV7Obdi7q+WonyGRNKTtU4MuehDk1X8PivR0mDn6jpa5oljc0r6c7mYwUnu
	 jxm48PB3YXItzSQmU6of12wIoMKCygt9oUaDzxmGDH0XALmFGfGsx3BFHD4R7qdPJ/bL3
	 HiDTeZDts1U7jVicdMMM0sNq9eZXcQhIvN+rjIcovmty0gIEDRTegLbGdMOYHhbSyhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bwqg1TNzWCLDTpJdCsAgQPudytJ1AiAoDce7Tlc5LO8=;
	b=xuuqahxHCgnxxjasSXsucs4qOkmrw1lghGbwTSjPdV6eb8F64bfB5EvqeH0JS3uEt3f9
	 76gVuW7ae0R44cBKI0x3fgyRQ77chWD+rgt1u/NwixbIz/b/ftIV8yZkz37xybUhFJMn8
	 /x2kFWqTk1qlgmzrviJrxx8Q7HCnAQQO6lcmj8VjL5r2Hh2/deM6PZIuJhCwwVtSGbShM
	 zGp0CiRBbNA573uk+lWGOyTgz193Yy/LpJQsYFr0/eXAepWLiWjGovdhkt2uMEfJOkQj1
	 VOrPI1g0yXqXtdujkBIaUfHtl7sMR2zMPax/5U/ZHu7VZ8j7C19zsHCtkbwyZ+u5BCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heWbPVvB;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AA9606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 03:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heWbPVvB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04bea9a93so13998255ad.3
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 19:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046438; x=1797651238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bwqg1TNzWCLDTpJdCsAgQPudytJ1AiAoDce7Tlc5LO8=;
        b=heWbPVvBoRj/IrbLyI896SIsTsQ8BUjsV76MFpady+p6NHz7aHQXIBhLI/3nqpgx2S
         J9dC1qjeWiWbdw6BWsMZwqXMp108WV85Z8qa8L+e/SgizB52gXiyamuUGYNe5vJ1/ph+
         JPkxDj+eZkIEbtbAitTcQgjHNh1AkhahfzGHbPpNvgSqIG708fPqI/u+PjqCyadr5ShV
         3mepYUHdMcsoRQaOOQKJYzGaQUKuZyVs2t9nSOflzSEhCQlMODJRcNMlmHa9/UVWgjsF
         rxTgL2bk7xOErSikA21i3Ss2RVMsasKiSGfcvaJyiApU4z3+l0eK5cvcofXBcSKWJcs/
         9srA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046438; x=1797651238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bwqg1TNzWCLDTpJdCsAgQPudytJ1AiAoDce7Tlc5LO8=;
        b=YoRajNRYV5mDzFsSiMCtDkPVVDZmtaoLKQFUAQi3MadwHHu2H2KEqwciKdbhAcnkBa
         S3JKSewr+3zyA4aDhNxuw+n6dUE+NNkY6GXKiyH81WMzjFuVN8N7XMKEs4Y8G6+3TOSg
         juoM2IBRHh5L3QFRvJ9b1vWZ4AXuJs2rEGVX81jdFQsw/4AyI1NTIKow8l1hKokz5qSB
         U3fHH8Erzszw26jct9m716YNUvfgQJbvWzMnj5wxRQwCEsMRpZEaeB0A1flThcJDPPp+
         iaeDsBpbhGrXPO0IDkMQ39bDMBSInMftdkQqSBfkU41INyWdUduPUnH90w3I5a0yHkIs
         RUtw==
X-Forwarded-Encrypted: i=1; AL+hErEQXbAWJkNJ3D4T4nfQ5zZRIokpAyYBcPT9gPAyclEW635qnv9q/mMtB9ALzVw311biL8c9/YbHiuIirhaqDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXdlMkM99wwMdxX85RRHAcFS3iR2mktxvfCQtFlzstHLzy0+jr
	a7gMvyscW21WrvBrPkUFwXN352i5134WjR2PkvmMdvbRP2lAqwP0xyUg
X-Gm-Gg: AZFdTZet1oKs4z4TeqU43kJZoS1UbDEuCHYJNmvGUGyjUvBNh15CvEQo0/YZj+CEZ+h
	iTU0CIiyFUstl/Jee0CICM23tbeVTRCI0gc7YY/jBUItmdtdChzdK0oMmriyWQCMXcnWKs36aGy
	Vs++eV7znQijJ8etRcBpNt3GqX8E0TEfQoqo2L2N1E8C6p1gtGTJHvc9jYWus1qKtg6yvtgtZHS
	w3pPl+3lGDQLLu2Iz4qEs/6jotze0MHF5255pYT09u0n2I1/9c4idfZeN5xbpeuY9f+sFtXVioj
	/CHaKbhj/OXfMwohgcRUUzAuLYcGZXdKfn6d764Mw5cmAAy3aTv9ml7IM9T87bRLOCec1OTMcS/
	HGL/5HK5v73ojDhiRvcs15YmHcsAcrHPD9/hb5COEy2/sxpnRzkTHfF/ZUSpnmsiQbicW8Y7/QS
	Y9xXgSvQGHWgHpI3iko6EydlEVc87fcBbTexwBUvzG2Dh+4lKkD9wGo5K5YFWGb/wBo4xc9gxUq
	HqgNF7lGtAR6zQ/40SHOTBZhCPD9QJFUW5SR3msgyq9SWJNQzI5l9IDa7W4kL4xp/dsIrS1IXAu
	ruTmMbSYeCj/PK/GuQNwnUDb1fZway/Vxkta7Nvhz5tv2Dzd9aQozub6rlNg7uURp6pSb/dDIv8
	jbe0PiL0R3GbiNUUqaNqmnrzOaRe7wWQp6K3PxJiVhV0YgDT56Ai5lFkFLE1tspO2kkIW0aRPgD
	Pegi1kiXemzp3SGvTnrE+aioZbo6DnJvx8chixszfsQKUhobBV0IINyWDxlJ7zKdPIiy+sEbNzB
	zthsm4q
X-Received: by 2002:a17:903:19c8:b0:2e9:b7ca:cd5e with SMTP id d9443c01a7336-2f47bb194f7mr45049755ad.62.1797046438283;
        Fri, 11 Dec 2026 19:33:58 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm29707945ad.40.2026.12.11.19.33.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:33:56 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 3/6] watchdog: booke_wdt: limit e500 timeouts to what the watchdog core handles
Date: Fri, 11 Dec 2026 19:33:43 -0800
Message-ID: <20261212033346.1029423-4-rosenp@gmail.com>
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

On e500, period_to_sec() of the shortest periods is far beyond 32 bits:
period 1 is about 2^63 / time base frequency seconds. max_timeout is an
unsigned int, so MAX_WDT_TIMEOUT is truncated to an arbitrary value, and
a long booke_wdt_period gives an initial timeout the watchdog core
cannot handle, as it computes the timeout in unsigned int milliseconds.

Limit both to UINT_MAX / 1000 seconds, the longest timeout the core
accepts from userspace.

Fixes: fa928ee8d4af ("watchdog: booke_wdt: Use infrastructure to check timeout limits")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index d4841c6a9162..e4d0e3da7248 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -87,7 +87,8 @@ static unsigned int sec_to_period(unsigned int secs)
 	return 0;
 }
 
-#define MAX_WDT_TIMEOUT		period_to_sec(1)
+/* The watchdog core works in unsigned int milliseconds */
+#define MAX_WDT_TIMEOUT		min(period_to_sec(1), UINT_MAX / 1000ULL)
 
 #else /* CONFIG_PPC_E500 */
 
@@ -269,7 +270,8 @@ static int __init booke_wdt_init(void)
 	}
 
 	booke_wdt_set_timeout(&booke_wdt_dev,
-			      period_to_sec(booke_wdt_period));
+			      min(period_to_sec(booke_wdt_period),
+				  UINT_MAX / 1000ULL));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
 	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
 	if (booke_wdt_enabled)
-- 
2.56.1

