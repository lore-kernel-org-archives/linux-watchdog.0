Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792860;
	b=C1mbUl69V9/ymtVjOI6xXkkaC0y/HG34wxhOX34d+LT8H8Tu0evdUrOJuuc2ylTyUnX6
	 go/UXQZgA6eQ6oUwbotZv8cswjlGqjamT6oCH1cbbfc8MxDu+J5ZiCc4CbF6rAoEw4+52
	 RC1vIzncBJGml+gJzrSYm8/7fAdokFLyCEtxZuN/sDBaEoNzMiJk5mmSXtYv/sKLXt3Bu
	 HQhQPzyXuReRjZJh1sE62FxC/tJTEg2LwpzlwY9abnRU6HU4YYx3BSnbrvmJFIEGNjsac
	 muuVRNTsGFn12CSk2GLQpbbYOOKrpp/icIQ2DP30f2ySgMnIPU0pGTzpFkJ7+DpxtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LJOerwha9s3NH7GCeEcXAMv2bXRuATarrGuRv+ey+mk=;
	b=A4sNzKm6+qKJtNCVWoSLgckxgnSGAsrl5VKesVhKZzj35PzEuJvV6SW+DuGSO5eml3Z7
	 QAC8XcBCAq8PgVLi1lkTNvi3eOls2SuI4pGb36E83A08hFwzpk2cfHf1DTGKu0pYeCNav
	 huXCgSi0L/UIBguB17FxGdppLahgnvLzphqVneEZx6rvkRwYlqmYvTyG7F88gjD904A61
	 sixtSbbwbU5v1wJXCc24YLPwxed/Uh92/w9KtOkW4Q1lRkPgytbd43qyI7O9vRSGtMpYE
	 PNqEGoWrY71BGp+GkL6oYxCXzLJiZVzbLEETJ0ABFgH55MefKYP9reK1SD8AF6y7wVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRIvG7vi;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BEC606A334
	for <linux-watchdog@vger.kernel.org>; Sun, 20 Dec 2026 18:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BEC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRIvG7vi
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866530caba5so639814a34.1
        for <linux-watchdog@vger.kernel.org>; Sun, 20 Dec 2026 10:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792859; x=1798397659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJOerwha9s3NH7GCeEcXAMv2bXRuATarrGuRv+ey+mk=;
        b=gRIvG7vijUe+hsJ3imKi3F+OcdhEEPlbvK9mjMfKGR2ENgVXPHu61ALGb1bgC95jDb
         9TNYYrqdWCLCq5bjsrdkHuUEKqdbLWcZM6pWhKEZPhNPJHLK9SgoIbjyhfLYM4PZluSM
         u2X7NpAzE9Zc9cunuZzNxTbTuvRAzG+MrhZsNHW/5iQb/0JnPd5QqXX0gD/o9m8JiUJ5
         uvQq6/6K5lqVJkwLdvHvdGWwJ8DewUVMgE3BKQW9uJw9/iJz1q/K1eD+Wf5tmvwnelks
         rUuj9qiXNDdXKgE+W0JeFMtgeqaWctZiiFb3jmmhB3i6I1MOy8cQZ6c5FEtE0WICtChR
         SeKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792859; x=1798397659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJOerwha9s3NH7GCeEcXAMv2bXRuATarrGuRv+ey+mk=;
        b=tAO1DNmZ7OadM0yEHK7UfqdOOLHnTH2klgnI9O+2jhDl8LSfLoph0hJCsXQH8Sd3cR
         23go2I9E7yPHgeGq3nIkkEA73FdIOQmuoPeNkQqwcfQhx0oNaFP/FXwRLIPWUtWoTL0c
         sNoxeNetkykGsGp8RD6jeZy4YZn+QoZZKNADU3UNWaHSalsU48zJEQGPW7Rgyp2+5q5b
         OD4SaeVQicC75x8HGwerYQOf5RZXk5EoTEsSTv8zkqSob90VtsI7WRRAynx62+WyzrpQ
         CF0Zy2bbD6gsPX7XFSckz3Qo1NtMQQR5Ypos46G1xhNipSrop7VSYjGmO8BldD9Ov2Ay
         cXHw==
X-Gm-Message-State: AB4q+uE/tvwEAOCNAcs2pcK86C8vQc0bKjQv/8qZt8E88mAztdBzTLq8
	bwY8cMl1ngbb++7A1L6bT6jEocrYFTsV2LLxiWbmWU5OVSPoG+0qoxrT
X-Gm-Gg: AZFdTZer2W4imxuhrP8pHPch7JC5G9Vhfr71sbPlG+rViIAil3h3D1NIX5zdZOQXfQr
	5lDqbaivp9ZeNDndiLMius0BXcaj4h6Frg+vXFjig0uTjNyruSiQtywcwjatUzQ0SE2YVxaB7jr
	ZYCHerziHO2Z1l0KwSgkB/jv3EtZjlYF27kV3IsYmvvH8sFHfOJRHdIbHl4hXvAZBkf9dyk2s5c
	xzZG/CDdEVtIAU0JmkQDYvt4a/5TZkKs5MT5WmNjI/6jHDhvZqUpYphXDNPtTu/6H8CcTbz1miR
	mC6Gdb9IxuqQVIBDRCmwvsVyWy05S5GzMm942cHXpz7iTkaagjBGYehOrJF/55+a36kJrAiMc+w
	EvyGkZN2SH9STD/UK0j//nCGDK24HsIAKfPjlYXLVfq3wqh63cNX38NA/DkxZs2D0Awm6N0EG0L
	U4fAQV0godqywXbKzhxv02I6gRgoKb2iElh0LLkyCD4jtPfvq7agU6atiPBCCarxWmtfA1GlHPN
	sem3RtzZHvBLLKhDrIMzoUUfsY9UnwCbbUEBcv5oxcpB6rCGIETN/ombmHb6tPy4jH2sxzm++rN
	KMdVFHG0TnDA+OMrX6iFJZOXBMP1fMZX6C10WTtOLToryt7b7y/Cay647sJcdrp+MjW5M0v4XMy
	ZgsIuYn7gRDM5crM5V4X1WUFco0/rEtsuYIJWzdQ=
X-Received: by 2002:a05:6830:268f:b0:866:6873:cb46 with SMTP id 46e09a7af769-8666873cd23mr838186a34.13.1797792859218;
        Sun, 20 Dec 2026 10:54:19 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665d8b26ccsm2281475a34.7.2026.12.20.10.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:54:18 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Johannes Thumshirn <jth@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Michael Moese <mmoese@suse.de>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] watchdog: menz069_wdt: release mem region if registration fails
Date: Sun, 20 Dec 2026 18:54:15 +0000
Message-ID: <20261220185415.3912469-1-bailuyao1997@gmail.com>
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

men_z069_probe() requests the IP core's register region with
mcb_request_mem(), which is not device-managed, and releases it on the
devm_ioremap() failure path and in remove(). The result of
watchdog_register_device() is returned directly, though. If the
registration fails, for example because no watchdog id is free or the
character device cannot be added, the region stays requested and every
later probe of the device fails in mcb_request_mem() with -EBUSY.

Release the region when watchdog_register_device() fails.

This was found with an experimental script that looks for probe
functions that return the result of their last registration call
directly although an earlier failure path in the same function releases
a resource. We wrote it for a research project that turns review
feedback on earlier kernel patches into search rules. The hit was then
checked by an AI code review agent, and I confirmed it by reading the
code.

I have no MEN hardware. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c with a test module that registers an MCB bus
without hardware behind it and adds a 16z069 device, so that the
unmodified men_z069_probe() runs through the bus core, with the N-th
allocation made to fail (fail-nth), for N = 1..74. Without this patch,
watchdog_register_device() failed in 43 runs; after each of them the
region was still requested (/proc/iomem: "200000000-200000fff :
z069-wdt") and probing the same device again without a fault returned
-EBUSY. With this patch it failed in 41 runs, the region was released
each time, and none of the following probes returned -EBUSY. Not tested
on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 81ceed41d0c2 ("watchdog: add driver for the MEN 16z069 IP-Core")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/watchdog/menz69_wdt.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/watchdog/menz69_wdt.c b/drivers/watchdog/menz69_wdt.c
index 61434604f902..523d864812ad 100644
--- a/drivers/watchdog/menz69_wdt.c
+++ b/drivers/watchdog/menz69_wdt.c
@@ -104,6 +104,7 @@ static int men_z069_probe(struct mcb_device *dev,
 {
 	struct men_z069_drv *drv;
 	struct resource *mem;
+	int ret;
 
 	drv = devm_kzalloc_obj(&dev->dev, struct men_z069_drv);
 	if (!drv)
@@ -130,7 +131,13 @@ static int men_z069_probe(struct mcb_device *dev,
 	drv->wdt.parent = &dev->dev;
 	mcb_set_drvdata(dev, drv);
 
-	return watchdog_register_device(&drv->wdt);
+	ret = watchdog_register_device(&drv->wdt);
+	if (ret) {
+		mcb_release_mem(mem);
+		return ret;
+	}
+
+	return 0;
 
 release_mem:
 	mcb_release_mem(mem);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

