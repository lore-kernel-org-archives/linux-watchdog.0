Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041228;
	b=3sy0Zz+xWUaqFkdLQZpSWTaHx0uCdUSMAvq4HA5HyoNtzA6yUW+XGbRH+SYmxyD6TJNL
	 ho16gNZcmndoxTHROaQzxo2JYS+y659KMzGsAxgsPMObpJnjdb2rgVz9QZI7qeNdlmYdP
	 XMFG3PFOwmf4SpHdhsE8RV0d3TydlJuh2Cb701gZaAYlPcVpq90AzB7jF+oOvkgW37/m1
	 1/H9M/jdwe92fJrbvZZo1Vj4J740w39xzOcp8CG2dgB+3bTzhoiBdRNWtkogR9jKmKdZ9
	 MnnAKcZLdZlGHryh61sEBHq4yHMcMPAcRncQtoQqvEFvjFQbkAiqeCwUb+amfNsEakw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ewjTcMo75OQ+WLIDU6Y2p7kLCmagqtdmZ9ktinuyqHw=;
	b=I/RD2AalggsYSqrpMh1GvcJR0zU+CJDrMJXVdmlSkTt69WvqQu44UmlgIUB5apxn8FW3
	 wH9NMEFXlNopDff8CE4h+nXwmFLFNHtyKkvLw4GYlC/05z8zDlPwG9BGrCJB4IpxNkcC4
	 Io1O2bcmz7YVD+r1FB5MSktf88JUkIM01w3HSnLPABxVoqtfnZBrTntnNXaelA/GVhF9k
	 9PvwCd7y+nBG6dbr7zn4ybA1PYOSordIh8hJNhDGpU1nirSlxjTZYJnHO26SgqE0y5LB2
	 QIeo2XfE86vFktWKN8YUwVbAF8ofitpF07v1owTAgXMICRwjhMAIVTKmMePcmHCkWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt4jS5rL;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE8F606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tt4jS5rL
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f402a5e13bso12263555ad.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 18:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041228; x=1797646028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewjTcMo75OQ+WLIDU6Y2p7kLCmagqtdmZ9ktinuyqHw=;
        b=tt4jS5rLCHyIDX5d+mSGTcG8pPVxQks6debX1kzjuKCY3UejjOLPWHVDeq0xJd34Ob
         xtYmH17woligQqRA5P2AnbR/3krwC1yoiS7A16XTkNijhVdWJYbVu4jlOIGhLh4RovwR
         ZS46ECR+9rgRY4kNqwFx0Rl7yAqnNYnz8iX575THJoE/rmWuqQgVQBtEHkCwr2pT5QU2
         7xBttKr8A66cOgOjr9DigEXQm/UZn91UXPpDrGt5wtT4ZNKCAUFPsmA5Z1+cislQMIwj
         YoDsB3fqel+SZtkW+NgIVJChXCVS/9zb2tqDxrAoAivrwoQwJ58dljJztDwHtlZ2Gg98
         +13Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041228; x=1797646028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewjTcMo75OQ+WLIDU6Y2p7kLCmagqtdmZ9ktinuyqHw=;
        b=ICJPaGka2JPfWVIc8PlHHEWIBhk2+OCFPpdV/kJv5/4TO8qFOF8N8jAUcwEJV59nNS
         eb65fuEcQMGcnaDtVr+HQnEecCYmqlspndiNeg1YZhaY4jSlikS4y2GyW1H9sGcJcZjH
         rtjsmoqfeoOPUMFA3qIVHx06wQmzNh9Kl1humQOR2xnVbUEgyAXWGfnxP/lj9HLyVPZN
         edg+bCm1FDzPnqJcKF4U9ekH8efU/5c9+NDoPdYbbA6MQfZRyplm7xcm/tQmhFmuNF33
         nP+upe75OdKNQJvMZDzC0oeNiDnWoFPdCek6h9SUIENjznUQgrgN1bBborC3TwfbJzFu
         WSUw==
X-Gm-Message-State: AB4q+uHs36niXlLCZfl8XLbSy0Xt0zH+o5/4mC6HCbE8bZDub5BqHsjR
	EUqFHqXrF4qWNRLz0yjw1LifjvcFT+B+ixnHFJB3vGYNBwPu5Y4gW1pn
X-Gm-Gg: AZFdTZf11h4s2UP9xEZU26SGfoG17Y7G/onJ6qub9wuvYwVZgrSMnOwy9QX7lCaAsjH
	CNaz+mRM9vTmewXj0/vog1DpWNETqOvAShsfyjoN4lX+v0VFBUV/ViQdWL33sG2xz9H0C6V1YHJ
	oqrucmm4Umym1c3NWuOwb+vJccMTl54Jrbrum3T2OyL24FQC3b4SkwVXUL2zmn2H+ELnDz/gxIG
	/DnwR/YipkJgn4VNpvjfKRiBZUZXd3qmNMmvLTHmLQemvlpC24xfTBiBwU1VVbt7PoLdvVwrEEl
	1mAHN5yZxhmej7mtz42IJ7l3u8w9FCPTq0hD4VNDHao7Lu4oonGFDi1yYqbwlwNzHuGBd/sB9E7
	jmdsdxiUhN4MAvReSs7opXvA4Fh0goT6i9yWJj70W7VZlEe11bPwXw8qWKOJ/tMEGU62qJQEMDa
	xuCwVvuN1tDhsRhHuIXsGalwa4vU6cxcMK/NZS5pxyCfFr5dXlQgfkuVKBAA0KZMeVeq8+duv+Y
	AjGml69fOGhzwZcp+oGULaPe/rJ0ARkAOzv+RChf1sMZWDP6kHohxljdUz+p5VNwSXgj2Q0zk+X
	0enYIuvZsnvNzSaqT1xnpMfFm25Q/CEWk4ERJniRZSg+os5l2AiT+qJ4OCkS2VlkybRnPZeqVwm
	DLBIRK//1x0l3WgqSeaiM+4VzvMlw27qMjmrmbQzyGeu1bUSts/4XnKlSG7kYZlo+kF1pjumWFq
	v1A07F7vMF1pHj52MG/blTfVQXNtsYDO460Bfr6k0fo0kZHZdvtjU/e/a0lkk=
X-Received: by 2002:a17:902:da88:b0:2ef:d54b:fb64 with SMTP id d9443c01a7336-2f47ba0d740mr41614145ad.47.1797041227531;
        Fri, 11 Dec 2026 18:07:07 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm28989415ad.12.2026.12.11.18.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:07:07 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v1 1/5] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Fri, 11 Dec 2026 18:06:48 -0800
Message-ID: <20261212020652.777628-2-rosenp@gmail.com>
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

TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
the watchdog by setting its period to 0. On e500 that selects the most
significant time base bit, which practically never toggles. On 4xx, WP 0
is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
APM82181. Stopping the watchdog therefore resets the board right away.

On a Meraki MX60 (APM82181), a magic close from userspace

  ubus call system watchdog '{"magicclose": true, "stop": true}'

resets the board at once, and TSR[WRS] reports a chip reset forced by the
watchdog after the reboot.

The 4xx watchdog cannot be stopped once it is started. Leave it running
and set WDOG_HW_RUNNING, so the watchdog core keeps pinging it.

Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1224d1737e87..b3e889b6c959 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -154,8 +154,9 @@ static void __booke_wdt_enable(void *data)
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * TCR[WRC] cannot be changed once it has been set to non-zero, but on e500
+ * we can effectively disable the watchdog by setting its period to the
+ * maximum value, which is period 0.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -180,6 +181,17 @@ static int booke_wdt_start(struct watchdog_device *wdog)
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
+	/*
+	 * On 4xx, period 0 is the shortest period (2^21 time base clocks), so
+	 * the disable sequence resets the board within milliseconds. The
+	 * watchdog cannot be stopped there once TCR[WRC] is set: keep it
+	 * running and let the watchdog core ping it.
+	 */
+	if (!IS_ENABLED(CONFIG_PPC_E500)) {
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
 	on_each_cpu(__booke_wdt_disable, NULL, 0);
 	pr_debug("watchdog disabled\n");
 
-- 
2.56.1

