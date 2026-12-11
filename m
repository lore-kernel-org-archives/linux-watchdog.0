Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974778;
	b=Hl1zLoEvozedhsgvC2cfAvSj5jH4ANhHs4RO+Gt/RpXt2vJvgaThywB59E5P3i+PmWIn
	 MbiJuKDXzTnK9TOeliWARKNJJHU+S1o95Zr3vMUiU8x/oCOSAVl8CtSUQthfJuLBjSZ3X
	 jJbzBNPRMtWri1DF/KFwwZBS23guGNKg7YkrBEiM081fXeo8ZzaHLODmd8S87hRNVxQod
	 8q5OPXSFWYNo14bye5HSjx4tf1PseB+UkWeJTZJSd6VT3+J8HsNa9y2KMOXDzVEQ7yB3l
	 WXwjWJ0E+yXUHVMqSM+iycxZpmG/H6JvDu+i3skrY3BdvsNUhTwckKKNh06oZNOslnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dd6JRStbDxsDrMjVFBW7keEWk9zkNu1Q19rw2tBncqM=;
	b=zLknhFGbubGp6qd0rbdZemZtnuwX3KJ+BvD1js2f7M6WiE0SalT0T0JC2AGdTRWmRY61
	 cv7tiy1+gWI9HagISMpkKCeHgl10o9uoY6RfsbYInPhzaVxLAJ0MgYCiygMu4UeS1lzFc
	 tKhjivAHMEXPQhHPpgwH3hFfKrwEWpK8aUSiOX0RIE8tGWKfLw22+F8neee9dLxp95He9
	 70BCT1mw56rES79zxeJrSFXtu+rlm44obA6NRLxhqIh82/XNS6sngb3ixJ9DoqpwMExSn
	 ApKKR5KZ2xL4Kw4hf6FwiOP1qHEW4pZw8SES/agtYCsfPOUNvltByNajq5i5weheO9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaHZIr+k;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E887606A31D
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 07:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E887606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaHZIr+k
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so432492a91.1
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 23:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974778; x=1797579578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dd6JRStbDxsDrMjVFBW7keEWk9zkNu1Q19rw2tBncqM=;
        b=CaHZIr+kuRvB36wHvFalaH6n2EPlmbbPsTqFOanc9rkdjEb0+/jALApIS3PU9fxcU4
         FpzlFJUWVZGaeAaKjKNhDfMI7o5868hIpZQvT7gNBZaxpsCij8ZbI4YFiSQSLbO8yhgb
         2mARQqQ0Cn9bDtHtCciD3wYaA8Hx4hmxu2kS46efpEiybjYxzDuUnRaDXLX+OAb5SAel
         oTd1PERp3XcxDmH5mstLj/sLvDPxtYn3zqN72fhENCWHuTtrGJ7Qr2e7LSr/AKTYlriN
         q4wbojmOAZHVAujsn1Wpy39Rmv5C8uY/s7pAaL3ginsDpOIsKtfj7Yp2bO5RVOqVJsZT
         ClKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974778; x=1797579578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dd6JRStbDxsDrMjVFBW7keEWk9zkNu1Q19rw2tBncqM=;
        b=qEzdLXMl3fk0tDyPSzIvxfvQH8D44hW2SFfAazdnuyOKILmoHF6DkpcocEnFp9csQi
         5lK4MT5EQczZkmERBGRIrwnCKYTFaGBSIhGa8KLzdR/TVpvFZ0EglX5I9b3FLyjh28Na
         rgRhrhjT7xCLmIV5KV3aUNbsC98PZrf5S4Wr1194DvqVDBWU4DduqcgzfY9rzixK1NM0
         ManJX+T32bjLCSstCjlMbpAarPb+4neRQO9+0/3fru+v0Gz9xzQqkJR2gXsCilRuK6ZM
         iTvfYZ0vZtmT4XrzwT9+XZdpdFtOOZ4q3cD00zSn+z+N7GfT4nJS7bnAMMh4dyrQTII1
         nASw==
X-Forwarded-Encrypted: i=1; AL+hErHW8xbjZlxE6zgpvrlEotV4lkBXKURJTGlSCFnherU3plYE4rfpQx6cSX1lipU2Zo7DIrTXJeq3qRPazaxYaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFq3Pb7/l4JF5xebnc1fpabzyvdctYVtzuQf1EFxNQjFkRIbmyv
	9kSpS7SHA8x7IscJ8dCWIy0BSMVH9OfYHxiQOKTs3IU7H3I7ATn5HzP4
X-Gm-Gg: AZFdTZdTkb+EtIMLtUXMjxKdJpjoVM1eK+pxf5ZcrnR3EW7e+NHYaT+z3qG4XqndJhT
	J6iX3QdOhm/rIMOt40BwL3BnACL204CirMvIhSWse1PXtj3yTT0xyC0G3GKD+bIuDIvbQ87ZbeH
	ZQ5xTSiAmezuVIB7skkULJw70D7XBkySHdgT6FHhOYw9cKNli6STZUfyCfTIXMI96y1K83NH7AB
	tPrikFzFotZo9gyX2MlmNsToMm/DrVd1yZdrHtvnBzUMiPauPPkQdE820GAXNct7JGA8rR9CO2S
	e04+7YDmHUT/NEYW3nn8RDX7k+a3EtG8l0R14CZSlQJUz+tFdIUq2tI3eGQZfJSHupMF+mYJyox
	qZPlTpWAoIfGEsv6I11GAwj+A4K9SCK20UuRrZ+jSPqw2pCth23OR4Wz/F7Scf6LlkpvEHjaYSZ
	mQ9pqSlsb0S+MbWCuHCHusoNb6J0HbFjtN5CCiSMos0gYTVql2xaSiMNIP5uoCJ3HTiz3hVNbvu
	cNq4ydvtRGMUl3AaIaZFF+wwa9X1Pd1tomOmrkEW7ejc0GX+B6+LhiwaQDIIZqoKNKxJUX+WbLD
	k1LUmExI30kfP4tOwWigQ3cf+3q8Nx7iTe8jSl6UujXHBmN8iCv8drggxE/WxjynfWxjup0IBNU
	kbXxZ9W0WIn3vp1Fns0EQFOflWqYMnYFm7VNqWJvOyNBQzK7NWpZZ+ZY6VaIPQVHFgpf4Qj5+R9
	K1rG5iObqFhPh353GBICcg9fEe4R2d90VnhVcH8KpYriy2bBbAJwncJ6yV2tg=
X-Received: by 2002:a17:90b:33c8:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b8ba828bd3mr1681620a91.48.1796974777830;
        Thu, 10 Dec 2026 23:39:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm1313094a91.2.2026.12.10.23.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:39:37 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 3/5] watchdog: orion: apply a new pretimeout immediately
Date: Thu, 10 Dec 2026 23:39:27 -0800
Message-ID: <20261211073929.976110-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073929.976110-1-rosenp@gmail.com>
References: <20261211073929.976110-1-rosenp@gmail.com>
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

Without a set_pretimeout operation the core only records a new
pretimeout, and TIMER1 keeps counting towards the old one until the
next ping. On a Linksys WRT3200ACM, setting an 8 s pretimeout one
second after pinging with a 10 s timeout produced no pretimeout event
before the next ping, and setting the pretimeout back to 0 did not
cancel an event that was already counting down.

The watchdog API only allows omitting set_pretimeout when the driver has
nothing to do but store the value, which is not the case here.

Add set_pretimeout. The pretimeout counts from the last ping, so when
the watchdog is active restart both counters with a ping.

Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 74d5266096ba..6763e78b4727 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -212,6 +212,21 @@ static int orion_wdt_ping(struct watchdog_device *wdt_dev)
 	return 0;
 }
 
+static int orion_wdt_set_pretimeout(struct watchdog_device *wdt_dev,
+				    unsigned int pretimeout)
+{
+	wdt_dev->pretimeout = pretimeout;
+
+	/*
+	 * The pretimeout counts from the last ping, so restart both
+	 * counters to apply it now rather than at the next ping.
+	 */
+	if (watchdog_active(wdt_dev))
+		return orion_wdt_ping(wdt_dev);
+
+	return 0;
+}
+
 static int armada375_start(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
@@ -407,6 +422,7 @@ static const struct watchdog_ops orion_wdt_ops = {
 	.start = orion_wdt_start,
 	.stop = orion_wdt_stop,
 	.ping = orion_wdt_ping,
+	.set_pretimeout = orion_wdt_set_pretimeout,
 	.get_timeleft = orion_wdt_get_timeleft,
 };
 
-- 
2.56.1

