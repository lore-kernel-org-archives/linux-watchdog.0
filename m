Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902237;
	b=TgNL0gP7APeI5wEbeiXF3RjzkzecXiRX6M8LJf5L5D21GvJfoLQuO+CVDik2E+KQvoLI
	 p1SaG44+YBtzOgOsTmW3uyYj0xtL0Kd1ZYfFnxwt3rjVOxkFXAu9dil1ig0uFUxR8654p
	 ghNBYxylF7ie2Nx1hYQ08JKy5JMGNgg8hAXa1glruS9NLyGMA6hNnM+Ubhnhyq8zd7tNd
	 lRgC/fDOenfvmWtBaD/D4yA6v2we0tAXXHuuG8DBycG+y5I/BZxkbbeuF33qTM/6XzhM3
	 zPjupPHjuDi6oEXxeqrTNDMg+e4TTfNwiZaZroZ+kE3khb9NPtVHq0Gngqw3UKMoUSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YyWK04RH+aEmmH1OqxXVARu6SeopXcryDAGeW2E8jPc=;
	b=zU968ar+irYSlsGGfLxtR3zOAbt0zQS3FINqj2f06pBXXCl7qzpkHi0ax3r9Xk4qs2rh
	 2knJXBnKVkc7xH0tAitGUrA6S8OL+wnxOGC29JReD69KZ8cPm9O0YsTdUlKEu2g3DcODl
	 cKk/H5A9cjtc/syCrnFW9TmzI6FKtbYtQ/Q9o/LfdNjlpPHx0gq5CDmTmBNjwm7ZMFJDS
	 gt3R9YOi+SUmJpcw9JPGFHpIT2exfgxbr7/tWuUD4M9ldpQY7TocIbn4BwSkWaBH4NbGc
	 Zn0MlvV0B02zrzIk/89r3m4SyCOwVFNeIJBo27V8fBidF2RiyWRLTTstXd/1ohI5UCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bg0pML/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04349606A31A;
	Thu, 10 Dec 2026 11:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg0pML/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5380F1F0092B;
	Thu, 10 Dec 2026 11:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902236;
	bh=YyWK04RH+aEmmH1OqxXVARu6SeopXcryDAGeW2E8jPc=;
	h=From:To:Cc:Subject:Date;
	b=bg0pML/xJ+ta0mE3BHUkR9u2ZFhVQA7v9BIMYGQnUAck5Swm9F42jTuVXLfya/h7q
	 7HzD13uC3tmt0l9UAW7yO1JwVWTc0y8cLn5kVTyF3VYdBWmJYy5t1f/Nd+NkcnZJOm
	 zuJgK1RYNQL6jgpviDw9Wvk3U76y15WxeQszCc/LGb08KS+loEBj003+oui3evPt2F
	 s6z1C7j2KpZtWwo1bmDvFiQWAkpFwZ2NfYijJTC53lew3NIDw9ThhVJhTPE2hAMfnn
	 5e0MOTBBlUb+cqig+J2WK8MSvNzJwXB5xKleoZpCaolfs6F0w1rz+vYYEet2cG3pLr
	 jeHmHs5ESTYQA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Serge Semin <Sergey.Semin@baikalelectronics.ru>,
	linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
Date: Thu, 10 Dec 2026 11:30:23 +0000
Message-ID: <20261210113032.2108990-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

dw_wdt_irq() is registered with IRQF_SHARED and unconditionally reads
WDOG_INTERRUPT_STATUS_REG_OFFSET.  Because dw_wdt_suspend() asserts
reset and disables the clocks during normal dpm_suspend() before
suspend_device_irqs() runs (and resume_device_irqs() runs before
dw_wdt_resume() re-enables them), a shared interrupt firing in either
window causes an unclocked register read while the watchdog is in reset.

Track suspended state with WRITE_ONCE()/READ_ONCE() and full I/O-capable
barriers (mb()/rmb()) so the posted MMIO read-back flush in
dw_wdt_resume() and the status register read in dw_wdt_irq() are ordered
portably across weakly-ordered architectures such as RISC-V, and
synchronise with any in-flight IRQ handler via synchronize_irq() before
asserting reset and gating clocks in dw_wdt_suspend().

Fixes: 46a1946314bf ("watchdog: dw_wdt: Add pre-timeouts support")
Closes: https://sashiko.dev/#/bug/linux-f2a43bc3-4f5e-47b2-8d47-8fd4d6ed485f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Add explicit mb()/rmb() barriers and WRITE_ONCE()/READ_ONCE() around the
   suspended flag so hardware MMIO ordering is guaranteed on weakly-ordered
   architectures (e.g. RISC-V)
 - Drop already-applied da9063 and octeon-wdt patches from the series

v1 => v2:
 - Rework dw_wdt suspend/resume shared IRQ synchronisation

 drivers/watchdog/dw_wdt.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index b9a34857810b..cca2415315a6 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -89,6 +89,8 @@ struct dw_wdt {
 	struct dw_wdt_timeout	timeouts[DW_WDT_NUM_TOPS];
 	struct watchdog_device	wdd;
 	struct reset_control	*rst;
+	int			irq;
+	bool			suspended;
 	/* Save/restore */
 	u32			control;
 	u32			timeout;
@@ -363,6 +365,12 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
 	struct dw_wdt *dw_wdt = devid;
 	u32 val;
 
+	if (READ_ONCE(dw_wdt->suspended))
+		return IRQ_NONE;
+
+	/* Pairs with mb() in dw_wdt_resume() before accessing MMIO registers. */
+	rmb();
+
 	/*
 	 * We don't clear the IRQ status. It's supposed to be done by the
 	 * following ping operations.
@@ -384,9 +392,17 @@ static int dw_wdt_suspend(struct device *dev)
 	dw_wdt->control = readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
 	dw_wdt->timeout = readl(dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 
+	WRITE_ONCE(dw_wdt->suspended, true);
+	if (dw_wdt->irq > 0)
+		synchronize_irq(dw_wdt->irq);
+
 	err = reset_control_assert(dw_wdt->rst);
-	if (err)
+	if (err) {
+		/* Pairs with rmb() in dw_wdt_irq(). */
+		mb();
+		WRITE_ONCE(dw_wdt->suspended, false);
 		return err;
+	}
 
 	clk_disable_unprepare(dw_wdt->pclk);
 	clk_disable_unprepare(dw_wdt->clk);
@@ -416,6 +432,12 @@ static int dw_wdt_resume(struct device *dev)
 
 	dw_wdt_ping(&dw_wdt->wdd);
 
+	/* Flush posted MMIO writes before unmasking the shared IRQ handler. */
+	readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
+	/* Pairs with rmb() in dw_wdt_irq() to order MMIO before suspended. */
+	mb();
+	WRITE_ONCE(dw_wdt->suspended, false);
+
 	return 0;
 
 unprepare_pclk:
@@ -619,7 +641,8 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
 	 */
 	ret = platform_get_irq_optional(pdev, 0);
 	if (ret > 0) {
-		ret = devm_request_irq(dev, ret, dw_wdt_irq,
+		dw_wdt->irq = ret;
+		ret = devm_request_irq(dev, dw_wdt->irq, dw_wdt_irq,
 				       IRQF_SHARED | IRQF_TRIGGER_RISING,
 				       pdev->name, dw_wdt);
 		if (ret)
-- 
2.56.1.987.g2ec0ab4260-goog

