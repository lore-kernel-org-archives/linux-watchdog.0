Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896777;
	b=BrjVDkKHzeZGw+NFSA7Tzqs6B+w0NFFW/xSYt5vv449tn1nbjfaCKrYM+7rxmBXaC6B1
	 bb58dQDehOCdElH6608BKmo/TTHkPsFEgovaVKbIonnGZK8qdGIC7K4UvJBF+CxeWws/U
	 d5ambQpT4rVY6GrraP0nJKxMBx5VKwfFu/J4RE1YNJIEqy/oPh9pFZ/mfM4KZOSyq70fv
	 PAACuwJ75z4LbJLjWYBKRwBHKbEF1Kb8p0fUfiwnqIp3N8lmnHlib+PhlypFWaj6d/7EV
	 q/R0p4AJ1Hoqdy1aTfWDeZrHjCw4dp8xBD+3JwTT3vl7hiNAvym5AM0A70/2POZIboA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Nx+qCO7v8Jn2KgkZdi5vh/jhu9eYdAkZSj8iSOv0MX4=;
	b=vQ2ROpdW72Mj6nUBON6znjeITdC2yb6c0UHtE/+trBz2q0lTa9wnkyIIzVFhHuyzyLNB
	 vpsdihCYjOQz9HsGHo5vqRfwn2ebqoV1+XZA++osRcL9nbnUR4yHz2P8++pCcPC2WRPql
	 B1uEYJCwd42e+JecekwicbtqO0jm+2pI827pr82z5ElhD9YO/tf7BCpXssVhxVJKz6dJs
	 JssnW2clsI5vRILQGQuWL4id6aXZCO/dxk4cpoogWeTyAwL2NIR0bRhjCxRHnkO78fuKW
	 CwG0KNF2/bUrrQkSAZjYg7h6gZwy0vHAmpQ2wdbQFUHTxRXBnKFU4WGOgXd9V+uTj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRIVjnym;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF55606A68E
	for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 23:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF55606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRIVjnym
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4d7034a99a9so116198b6e.3
        for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 15:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896772; x=1798501572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nx+qCO7v8Jn2KgkZdi5vh/jhu9eYdAkZSj8iSOv0MX4=;
        b=QRIVjnymmcJn1uVpwARZIKQewqUq0on15VQt+QPZk6+wY+yQlbyCFOoUzcU+QrqP5a
         S4kVyDNiYJxX4hFnQt5NVBws0eU+9iD6E3aHEOScgHgfZQFBx/fk6BpUwYNJieN1cL7A
         klmxcBx9UP39oEtwhu+tYGEbHE5lSvjGWbefnTS2U6cksnAQ+elNxKaa+hbS6TQMlkSO
         4C9gdE5V05y4tYZUgPfL3BH83SM/Jm4C/azSJyfMTujn5ERJP4J58EjPD9QoKvm5x5/Y
         p5lco+S6MYLk8ZRPRb2A3ZgUlGWCs4uRrAODZ4c3n30AUFZcu6XOVvgeFmhN0bSvysn3
         7rRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896772; x=1798501572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nx+qCO7v8Jn2KgkZdi5vh/jhu9eYdAkZSj8iSOv0MX4=;
        b=CHYXT91CHKB5eWW//UwoqFTKMXfto/HsztR2tPNScnVe+Mn9Xvv3Y7TMbQ2BxiM/Dp
         Phl0tgDqzexUtjTPInUcVP/c/NK0lNgmyesf+tY/cjaAB1eeSZGAD5l2RBdKkgpFUaNy
         t1SV2I1iGGOxN5hvF9sdAlOoVK1Xw2TEy0ohXMiydzi86mbUblOLswwyYokEE/e6dt0g
         R8gwb8QNUuXTEN90666pne9cdPqsGajEIt99pwrULUhDchmnkCZ4lsSvc1H9nmgIh2cS
         lwsezQSXHU2k2CVqA0R+R/QwBX+yDeQdCGUiz+qWC1bladPxnodAtuLpCi1ANzWoHaLq
         WxKQ==
X-Gm-Message-State: AB4q+uEJHcTt0+0kb+XSOnev438MLVJDP1NfpWH+2bShmRWTExQrcfvv
	gmTClrDCcdC0wWw4ZPKc7IcafPD1mMV2JcuAAGIm9QI7VbL2cku6STfW
X-Gm-Gg: AZFdTZfv+x6a+985xhHnteSgE6uft9lW023Rc+75rs8fburaudUVAro0J8tLh76Sjwd
	272eVRChuFyuMyrR+a36CKwo8D3V5gyIvth4dmkOJ9OqOI1zZc2A1spGDomiWafn70hMusBIOmi
	OQyEub2/UN8HmQq1ykvA0RYGcWoOp4jt9BpUBVQNYJ6PNdDpu+8bzOqdmUsI6spsHbSilBfgUhR
	+b4Y86Pi+Rj/LQd/p4YtUBnubOT4/bgYOZIamGqqsspl9LWZrz8xVgghy8aQ3ieRoPgMOklk2ng
	lYLIFSvxQULFryW91AM9jcbro8JzzEYpbzTzfqYALlLfI+ZAb0fUDOxHeG4k7mABSrR6IOZU8JY
	E+/lLtm98abcfSiJxfEC/odou1+THTmj8NjSHI7sHk1JDiXdRsFj2SA09ltMVrVQmQ7n70gbzAk
	FZwTwCrYtw6yTngyhffvwvHum8BjJglzuEu6+v1jpSfK2MNhObKX5yl+SAPGYI9XfQt6YfWXjky
	iQGB8DO7c9HKAiXOQFQZqHU1cCogDLjl2imGsw0bv2fSCXZGp3WMhcQ017BdbdKoZCmCYaXmgdE
	lrtmOKE1oEW7kro12BYB9FCkUbp4uICwOPaO2ChzV4hE9FBNGrmVzt+1i+QDnDVFGahoCR8gsv3
	lS5vwssnJIu/YqfCzG8fjaa5EO5ncFlIpjT3+rP8=
X-Received: by 2002:a05:6808:1310:b0:580:4669:9eed with SMTP id 5614622812f47-5899d8ba5bamr346661b6e.59.1797896771628;
        Mon, 21 Dec 2026 15:46:11 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664aad72sm5883376b6e.8.2026.12.21.15.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:46:11 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Johannes Thumshirn <jth@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Michael Moese <mmoese@suse.de>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] watchdog: menz069_wdt: release mem region if registration fails
Date: Mon, 21 Dec 2026 23:46:03 +0000
Message-ID: <20261221234603.1012221-1-bailuyao1997@gmail.com>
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
v7.4-769-g64d0b2eb8742 with a test module that registers an MCB bus
without hardware behind it and adds a 16z069 device, so that the
unmodified men_z069_probe() runs through the bus core, with the N-th
allocation made to fail (fail-nth), N counting up from 1 until a run no
longer reaches its fault (74 runs). Without this patch,
watchdog_register_device() failed in 40 runs; after each of them the
region was still requested (/proc/iomem: "200000000-200000fff :
z069-wdt") and probing the same device again without a fault returned
-EBUSY. With this patch it failed in 39 runs and the region was free
after each of them; a final probe without a fault bound the driver. Not
tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 81ceed41d0c2 ("watchdog: add driver for the MEN 16z069 IP-Core")
Reviewed-by: Michael Moese <mmoese@suse.de>
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/watchdog/menz69_wdt.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

Changes in v2:
- Shorter error path, as suggested by Michael Moese: release the region
  if ret is set and return ret in both cases. No functional change from
  v1. I kept Michael's Reviewed-by because this is the form he proposed.
- The automated review of v1 suggested going to the release_mem label
  instead. That needs the label to return a variable and a change to
  the devm_ioremap() failure path, so I took the smaller change.
- Test rerun with v2 on v7.4-769-g64d0b2eb8742; numbers in the commit
  message updated.

v1: https://lore.kernel.org/r/20261220185415.3912469-1-bailuyao1997@gmail.com

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/watchdog/menz69_wdt.c b/drivers/watchdog/menz69_wdt.c
index 61434604f902..42c3147c0fa8 100644
--- a/drivers/watchdog/menz69_wdt.c
+++ b/drivers/watchdog/menz69_wdt.c
@@ -104,6 +104,7 @@ static int men_z069_probe(struct mcb_device *dev,
 {
 	struct men_z069_drv *drv;
 	struct resource *mem;
+	int ret;
 
 	drv = devm_kzalloc_obj(&dev->dev, struct men_z069_drv);
 	if (!drv)
@@ -130,7 +131,11 @@ static int men_z069_probe(struct mcb_device *dev,
 	drv->wdt.parent = &dev->dev;
 	mcb_set_drvdata(dev, drv);
 
-	return watchdog_register_device(&drv->wdt);
+	ret = watchdog_register_device(&drv->wdt);
+	if (ret)
+		mcb_release_mem(mem);
+
+	return ret;
 
 release_mem:
 	mcb_release_mem(mem);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

