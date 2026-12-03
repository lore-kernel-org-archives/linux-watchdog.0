Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319054;
	b=k2Shf51Hl3N9LrlBdjH6jfA27RKKZSwRiJqB+Hm4VeWncOjXXM3koV2nalFlp4hQeeES
	 FnUyFr0AiM80fjpWhTaQWYHMATZ5yFkHdyNVkWdHRhy2otW0EMgPlXC7NoE67Ay5nNzcu
	 z292bwgdI4nqCSgwl5l4KEG01BjLd85OHUmldgOfMggcR1UdLEGfLrlXAx+o9R3Y7LytU
	 JT4Q3cV1kxUgPI7JqfsmnfOAhmRK9Lo7IA4AfvlB21Ythh3LYq89NrOEr0HErYu82Q8/O
	 9WGeCDZTDkOGsEpD1E/aRmzgHvqX6Vgf0WkEyA9DUSDvylmDqi6wkn6RpJs+VQkfAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V+kD0WtN7EueLc3h/gwmyBW/qEZBirsW5lbGXmzN24c=;
	b=l0CofQrY1CrTKptiJJ7pxtCEZNTI6MjpkARZRDbjgAYhRCcHDmxygz0rEfa720unvfQO
	 qkuniR0pL5vuXZlbnqdoUg1u9CEL1YO46DhfYeiVq4+QfF/gsFUA0+INVp2p0rCg94hq2
	 iuazl/u2ls6jHFHr7An4RfcQfi/8VLzl813JJvWxCOLccdtzv5Z7T8s0xcbqTHK1jGYHH
	 oZ3q8eXeHq50R9ZMeJA1ghILgvRgiVUnalZ61jVjgqF7LW3CaAmZCgMW56RjHiYJyKd9O
	 11RXmKfDE56yig/IvqNt6FIS0YLceT2bRQftSgefNCnXCpTXd4plur3AOeNJttQdcQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GodBFECK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294EF606A337;
	Thu,  3 Dec 2026 17:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GodBFECK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14ED51F0089B;
	Thu,  3 Dec 2026 17:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319053;
	bh=V+kD0WtN7EueLc3h/gwmyBW/qEZBirsW5lbGXmzN24c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GodBFECKimYxyOdo/RdV8JD3po6TyWKJNkXrzw1uDmW2zsZrUYDvUorGzew+/8iCS
	 UazV0aC8OVSTjkYAd6ScpZV/tWy3rnTKBO3nZb6vG3lYjStvv98kXzi9qdza8GivMO
	 B/0DBcn6V7TTrtLCDa+KDBkx/hKqtInK4aP4yRgY4hG8FSKqNmDQfGMi53Z2TeCws3
	 gUJG/hfcu+clAo6Qa6pBEW/rNJ+lVEIOhzsBqkmLWj6UFOayb1dbYBkCfY2NXBRBBG
	 WghmNnfyKOGQPVGgGhaayrRMWpGZ3u8SzLCEhdl2bJAoIaiFR2CFc0Cbf/XYu9u6OL
	 NzfvGU/kZxapw==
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
Subject: [PATCH 1/6] watchdog: da9063: Stop ping worker on system suspend
Date: Thu,  3 Dec 2026 17:30:04 +0000
Message-ID: <20261203173039.1142495-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203173039.1142495-1-lee@kernel.org>
References: <20261203173039.1142495-1-lee@kernel.org>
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
registering the watchdog device.

Fixes: a7ceca4398bc ("watchdog: da9063: optionally disable watchdog during suspend")
Closes: https://sashiko.dev/#/bug/linux-896288e5-bcfa-4a54-b0d6-ddb5d024eff1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/watchdog/da9063_wdt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/watchdog/da9063_wdt.c b/drivers/watchdog/da9063_wdt.c
index ca901a755b3a..7ebf8d9e04ac 100644
--- a/drivers/watchdog/da9063_wdt.c
+++ b/drivers/watchdog/da9063_wdt.c
@@ -260,6 +260,8 @@ static int da9063_wdt_probe(struct platform_device *pdev)
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
 	}
 
+	watchdog_stop_ping_on_suspend(wdd);
+
 	return devm_watchdog_register_device(dev, wdd);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

