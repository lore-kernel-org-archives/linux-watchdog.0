Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734227;
	b=I4WW0e4PwcakUADFv06PBTA162nb4BpoV8l4+bmErtevHtQgWIXpyfEJ7bLbhXEU22Dg
	 IcGlIC7hzytPovLNakf3tYuGLMzwMd9srSQFNK51jyEvfIHUwpdfqxxGlfjqGH56SalJ5
	 Mx16inFLD8TgGCFWW9768AA5bwbbaYC+tXIPb32Naub+JYnM10KJhItekywcosEN5wLqf
	 uZ4Z3Dmwj5pC+wv2ikiqflxjMex4arzWebf6N+nqNiRqZxJ6FvJ/OK3tC9WRK7ByMrGuT
	 LomzsWnzxiWFg15y9oOxrscNUztyfd/FpICjX0n84SH0v9PC2+/q/1dLco36R/o4QBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d9IH8cbwNu+lKm0NWsuwVtCWkX+GBWs8ax33VK/RYbY=;
	b=5QVxz3QSR/IXnO8WixdayxIfr79kIBzmLD1QXm4P6gLxvndex4Ofn2fb3CEglHAR2+wD
	 z/ZGlp0xpghZhu2XZylUxsvp+znopV74ZMe7Q0LWmGWKSPngcdapBBZ3sd7EYR1WUNE5q
	 NpIBl+grznm1VLaa63lKagCpZt0FfSPmqk7n4DzFEHXI5zL/KdAn3gh9PPGGdApgr9izA
	 N3e9hZ2RLPZ2OJEfJgHwh4bKEzKhAhmiHw5qnYs3oTeOq8V6B3bhDnPxj/IqM/NsPDW6u
	 Sku4bVx5iWTh+ZBfOoEI9z2KnAN1bBclW4DaGgnAaiFp0GyDCJ4IlNUeyQeyWalYHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMHXzBve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8473E606A31D;
	Tue,  8 Dec 2026 12:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMHXzBve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 816BC1F0092B;
	Tue,  8 Dec 2026 12:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734227;
	bh=d9IH8cbwNu+lKm0NWsuwVtCWkX+GBWs8ax33VK/RYbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZMHXzBveWMsT+2OlLVjloKEXKs1r7CDJE3bvwPNjfOFahRDscgmsx4xBvm72sVrHV
	 ZERhR0S7CAIzSr/is1/0sVwiri81n72qQoJL3OVCFTJsh3djo2kMrnYrWjHBSPAAk5
	 rm1BqMT9YovKAoRcQEE34fPnZh7vAKJizbEv03hkSU++DcPhZDcVb6OfUhyxgdX/I3
	 I+wVV5sa6Fb+AUrfIJObeWhDxEYQWD5lX4inCsufJGtYx0L1eWvJ8oROLcUlw65GXk
	 KWOnTmvwB9bUGxbkv2UuaqykGSvEiT/9i5xbAVaQlnFuaka2++eqkGJI+xPAOwweRh
	 OYCs1xNvedGxg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Support Opensource <support.opensource@diasemi.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>,
	Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>,
	Primoz Fiser <primoz.fiser@norik.com>,
	linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] watchdog: da9063: Stop ping worker on system suspend
Date: Tue,  8 Dec 2026 12:49:55 +0000
Message-ID: <20261208125014.4059679-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208125014.4059679-1-lee@kernel.org>
References: <20261208125014.4059679-1-lee@kernel.org>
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

da9063_wdt_probe() sets min_hw_heartbeat_ms and may set WDOG_HW_RUNNING,
and da9063_wdt_suspend() stops the watchdog when dlg,use-sw-pm is set,
but watchdog_stop_ping_on_suspend() is never called.  Because
system_state only switches to SYSTEM_SUSPEND after dpm_suspend() has
already suspended the I2C bus and returns to SYSTEM_RUNNING before
dpm_resume() restores it, the non-freezable watchdog kworker can issue
I2C transfers over a suspended bus.

Call watchdog_stop_ping_on_suspend() in da9063_wdt_probe() before
registering the watchdog device, and record the restart timestamp via
watchdog_set_last_hw_keepalive(wdd, 0) after da9063_wdt_start() in
da9063_wdt_resume() so watchdog_dev_resume() respects the 256 ms
reset-protection window on resume.

Fixes: a7ceca4398bc ("watchdog: da9063: optionally disable watchdog during suspend")
Closes: https://sashiko.dev/#/bug/linux-896288e5-bcfa-4a54-b0d6-ddb5d024eff1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Call watchdog_set_last_hw_keepalive(wdd, 0) in da9063_wdt_resume() to preserve the 256 ms reset-protection interval after resume

 drivers/watchdog/da9063_wdt.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/da9063_wdt.c b/drivers/watchdog/da9063_wdt.c
index ca901a755b3a..72a686db24d7 100644
--- a/drivers/watchdog/da9063_wdt.c
+++ b/drivers/watchdog/da9063_wdt.c
@@ -260,6 +260,8 @@ static int da9063_wdt_probe(struct platform_device *pdev)
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
 	}
 
+	watchdog_stop_ping_on_suspend(wdd);
+
 	return devm_watchdog_register_device(dev, wdd);
 }
 
@@ -285,8 +287,15 @@ static int da9063_wdt_resume(struct device *dev)
 	if (!da9063->use_sw_pm)
 		return 0;
 
-	if (watchdog_active(wdd) || watchdog_hw_running(wdd))
-		return da9063_wdt_start(wdd);
+	if (watchdog_active(wdd) || watchdog_hw_running(wdd)) {
+		int ret;
+
+		ret = da9063_wdt_start(wdd);
+		if (ret)
+			return ret;
+
+		watchdog_set_last_hw_keepalive(wdd, 0);
+	}
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

