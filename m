Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752760;
	b=ofAQTsPsrQDNU+eus2f1SycFym2YXUJIPobH7wC+cqWGxfk25CBARbEoKUxtNrWUpql3
	 tC9Oddjg96roT9CrdLkA0ITMcyaFoftlBuVeYbY04+nyf4DeMz1Gd1RHgFrRkK/lGTWMi
	 JWZh2MOnOGa/Fu1hCtTfewOvW4WR/jXfM/X7nBSZ+Ct5NGOJk0ogCIYwYYvHRgUdu41YJ
	 O4v0LrU56xULJpiks7QczK0FqzCx46kyeVuoAkucnc1XWuqYyx5dvIVt5ZTm8NXd+fYdC
	 x5U6PNSkREgWZUXh+E4iIoDLixwYJmLh0FnRCRGrFdUTdhqQiFcvyj8fz2HddWlJBvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752760;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=K4nmgh5zob1UrOMd4rzP4PuExNw/z7ipVN8FT9jXxNA=;
	b=jHaBHmVVyhHP3ZHL8Tu2sBPMNX+rU1/YF69I2gvSrStbXAtOXwNEQGhGr/bn9Ki40oYF
	 HrSmuwYv5Cl9EyvjabYF5D5W5fe4n9gTI/bF/276+9/IMGHQvjj4VeneScLb0RI6qvu1c
	 ye/fv5meGMHiVxVtP69m8KboZg+5Q4L9PnMFxmEETyXMGsWItV2ARchNVGPlBMAaTEzKL
	 KGtkfk2MwCGJ0Cc++R+YRtbfgqOCumkx8CQfq/sIKwU3A4ehmSmxJRjjfzX0yqF9W+7NE
	 AU94gGOyAmpFlgSbQX5d138U9iTarkUSLMe8mZGbuMXPP/pPPrKxMHT/yC8N5icEA6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdcWpuDt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04C5606A31D;
	Tue,  8 Dec 2026 17:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdcWpuDt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796752760;
	b=oovsEEG0eneAbJLENYY5vdpP7Hn/jXhCnTb31CsKZjHBVZ21QJGgfvWSc+tNJDw44kZ8
	 QHrMnhFgw1sZ159NQ6Rjtqthr+NobSNWNAyPJYUbOMk4laJezpVnzYET1Isocp1sTXYHG
	 1pLFlhDg8QbN94mtsWhHhZc7VXbvLx5ogNLZIQSVgzEer9tfRSakjlMzpEj+T4lmhflUH
	 CWn3p2tGpZLFuZcxUiM87dfsB06I0ORvMZeBjiWW2dPQ3A5fTgpYzX777GGGbmOxj3fGY
	 Cehqywz0kXUOdIyDMskG/6pSnNZfrlj+wKoiLCYnJEUkqnp5RhyKNaEmyVN99qFteSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796752760;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=K4nmgh5zob1UrOMd4rzP4PuExNw/z7ipVN8FT9jXxNA=;
	b=c8kj35VeXz2bYzwacg6UQ+Ty53yHbwTHjSjFWMDprwSomgHEooMRzPIYdxWONS7/LvEJ
	 KP7+MhOAPfHvu2i5OwuDh/Fx8pX/fq7HpGdLiK5gnK/l+GRbzlcAU2KNxDXlgeV45p4xq
	 WDSHC6CX23CYYqtPWxNK/SdfnFy7p2cFDhQuuWNevItr6nMC32snzlSdeVTQgvqFWQVlq
	 FnUUZOu8oLvkWI0GXWBigtj0A5Oc6eOPOoLeLZgHFJexKBxWWNktbbA5U9YZliFY0qalJ
	 HYFdRwO7brkx7dHNxZPhEfh4cRheQgPggOZwFfRbCp1vJI02eBNdXtr1aAOWgAkqPMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E56451F0092B;
	Tue,  8 Dec 2026 17:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752760;
	bh=K4nmgh5zob1UrOMd4rzP4PuExNw/z7ipVN8FT9jXxNA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AdcWpuDts5claYC40vjaq+5xtPlfvj76WugtzEBTdBWJj242KQ5Ky9lAYOPsiQA6z
	 gsZGcFAwP+L/z5y6Np0Iw0tubk2FqlI6iZVskhr6UIB/mmbcw0jlRZQDNhibS1HcHd
	 a8gIZhSUhCyVL3BAt9Bs+EVHwV84KaO1olXgXCKa6dIqGdW5h3G6GEyi9Wk1Qj0UG1
	 eFSqv/Kd6OJ4ayZU/ADdmPQPCuQ0SJXkgC/bQJnTC/NVQCQXOrWA+LXfCRcJDoJFWY
	 aqRa1I+SnrqCkD1WZOxKASSlrQIJfqjatRpIePyMaGVrWW471jxTt7lrzGjr3ZL6I1
	 T2ZmlBjd2aI1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 645CD51460;
	Tue,  8 Dec 2026 17:59:19 +0000 (UTC)
From: James Buck via B4 Relay <devnull+jbuck2005.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 12:59:19 -0500
Subject: [PATCH] watchdog: sbsa_gwdt: restore WOR on resume
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-sbsa-wor2-v1-1-d286d54fadd6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3eKk4kTd8vwiI91kC0sjQ0sjE2OjNEMloPqCotS0zAqwWdGxtbU
 AxmNeOFsAAAA=
X-Change-ID: 20261208-sbsa-wor2-c892192432f1
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org, James Buck <jbuck2005+linux@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796752759; l=2725;
 i=jbuck2005@gmail.com; s=20261208; h=from:subject:message-id;
 bh=fPdylOCYy3Ro6DM2/oVeW87AESDZydjNMi4sLrwuvMk=;
 b=orVQzZ5DrRfo6UJMCXGDengyfuC1BAC4QeldqlG2b6Ag/7R1o6sbeve1sg1UIphmBiRuBaB4n
 DEjQDW9f2ijCHapz6tmqDmN2YCwMOkfqeIoA6RI9r5jmmYeoHofBOeh
X-Developer-Key: i=jbuck2005@gmail.com; a=ed25519;
 pk=LmNzr/W1tT/QVymgnQF1QVNS3MKhPSgg38UOQ0gYYGw=
X-Endpoint-Received: by B4 Relay for jbuck2005@gmail.com/20261208 with
 auth_id=1805
X-Original-From: James Buck <jbuck2005@gmail.com>
Reply-To: jbuck2005@gmail.com

From: James Buck <jbuck2005+linux@gmail.com>

The driver programs the watchdog offset register (WOR) at probe and
when the timeout changes, and only toggles WCS.EN across system sleep.
It assumes that WOR keeps its value while the system is suspended.

The SBSA does not require firmware to preserve WOR across a system
suspend, and the firmware on the Orange Pi 6 (CIX Sky1, ACPI) does not:
after resuming from deep suspend (S3), both WCS and WOR read back as 0.
The watchdog is disabled at that point, so nothing happens until it is
next enabled. When systemd then opens /dev/watchdog to arm it for the
reboot, sbsa_gwdt_start() sets WCS.EN with WOR = 0, the watchdog
expires immediately and resets the system before the kernel has shut
down its devices. On this board that happens about 0.2 s after
reboot.target is reached, and the NVMe drive records an unsafe
shutdown for every reboot that follows a suspend.

Program WOR from the current timeout at resume, before the watchdog
can be enabled again. Writing WOR also refreshes the watchdog, so this
is safe whether or not it is running.

Tested on an Orange Pi 6 with firmware dated 2026-11-18: three cycles
of two deep suspends followed by a warm reboot. Before this change the
board was reset 0.2 s after reboot.target; with it, every reboot shuts
the NVMe drive down and restarts normally, and the drive's unsafe
shutdown count stays the same.

Fixes: 57d2caaabfc7 ("Watchdog: introduce ARM SBSA watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
---
Applies to watchdog-next; board-tested on a 7.3.8 kernel.
---
 drivers/watchdog/sbsa_gwdt.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index 537c48b88..34c9aaad2 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -431,11 +431,18 @@ static int __maybe_unused sbsa_gwdt_suspend(struct device *dev)
 	return 0;
 }
 
-/* Enable watchdog if necessary */
+/* Restore the timeout and enable watchdog if necessary */
 static int __maybe_unused sbsa_gwdt_resume(struct device *dev)
 {
 	struct sbsa_gwdt *gwdt = dev_get_drvdata(dev);
 
+	/*
+	 * Firmware is not required to preserve WOR across system sleep, and
+	 * some clear it. Enabling the watchdog with WOR = 0 makes it expire
+	 * at once, so program it again before it can be enabled.
+	 */
+	sbsa_gwdt_set_timeout(&gwdt->wdd, gwdt->wdd.timeout);
+
 	if (watchdog_hw_running(&gwdt->wdd))
 		sbsa_gwdt_start(&gwdt->wdd);
 

---
base-commit: 132681e73aefe274eb369854f6d142f125be5a32
change-id: 20261208-sbsa-wor2-c892192432f1

Best regards,
-- 
James Buck <jbuck2005@gmail.com>


