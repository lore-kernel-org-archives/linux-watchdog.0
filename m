Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319060;
	b=krxp0Oc+eUTy2sxOBMrGVG8gth7NUQxzQ5fnjucQP+7tKHm3kfpQIsO+zg8y5u3UbRIf
	 yQkC9VWsDtKzp/sB7EigjhJDnD8OYv6W7FWtUOAiohfRCxCru2Bt5ADjfIbZcxYdsRUox
	 P+gInGPLwArxGaUlO9hz9D8ZoXsdnniGu3OWcFMlmaa0VV5PPsRvW/XwHRPcZ4rGeK8TI
	 m8JXtHZblGMWXvJLpO0l86R3/xYcdviUVWgOaPxfvxNxYnfYgD0qiQzl++QdXMDxIfORF
	 gHKdLt3c2/pjDReog5tEqDcbmp7B9Zgd9TMuH9XDtAh6uBJD02wEmpmVqIzntA9NJvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZfrdwRvMI+aIdVBzpfr/eiEB13wvDTP98mLHxN+GAcE=;
	b=BF+d5yp4r0pqLGefj1SstTRUcWfNPIUN+jEhTnHiBqWhuZZsoJ2x8GYBE+vRjabKMqDJ
	 znQ5c5vsJHHGgOylLnFHn4DtZlXJK6YAXsZPZwxn5zdnEpv+C28AvBxlIXKJlKGw1Esvb
	 g/pebVKRlznlgEXGD4BLH2LTTjJ9mkU2bqICmj2UNYurEEvpzPUsJu1tOps6Yw4ElgL6R
	 zX5sltZPP0yaGlVvJplFZSnqrl8ILjPQTj9MjDatP67djUMtZQdmQDhgNYrciDit6aKED
	 87hf1x6OziOlSy8bEdNaWQYn/vKD4g+dSvXtrWyP05GYSDxnCOtqo9zrGVdM+/mvgjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUlojsCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DCF606A322;
	Thu,  3 Dec 2026 17:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUlojsCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C83F1F000C1;
	Thu,  3 Dec 2026 17:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319060;
	bh=ZfrdwRvMI+aIdVBzpfr/eiEB13wvDTP98mLHxN+GAcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oUlojsCSYbkOTgHfkPzgCdzEPa7VencC/N2OuRxswQIObvjvbEZgax5BeE95jtvIW
	 aeioqZ9RhoPxJI5X3f8YGAhYuSZMtHIP0UD0GJuI0c5UnUDk6qMK0O6gZk7LMq22YY
	 QJICtUFCJ1FFtjpBEEbFdlfPa9IC0gWvn9YO5J4jPog3y3OI15cCo5tb1wxL4LAWpz
	 iHNZUPHufRu1yvFXRlBWBrYmDlhaaVewe/yTLwHB3SgHDoCtehSpbQea8sTdeA4l7A
	 QKffdJ5zcGlCY73iByUyxxOAKJM0GHjWATV82sARGNF+6mY7WuggnZgWEmLSrNeRF7
	 mO8V+IrmGfAVA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Serge Semin <Sergey.Semin@baikalelectronics.ru>,
	linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
Date: Thu,  3 Dec 2026 17:30:05 +0000
Message-ID: <20261203173039.1142495-3-lee@kernel.org>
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

dw_wdt_irq() is registered with IRQF_SHARED and unconditionally reads
WDOG_INTERRUPT_STATUS_REG_OFFSET.  Because dw_wdt_suspend() asserts
reset and disables the clocks during normal dpm_suspend() before
suspend_device_irqs() runs (and resume_device_irqs() runs before
dw_wdt_resume() re-enables them), a shared interrupt firing in either
window causes an unclocked register read while the watchdog is in reset.

Track suspended state with acquire/release ordering and synchronise
with any in-flight IRQ handler via synchronize_irq() before asserting
reset and gating clocks in dw_wdt_suspend().

Fixes: 46a1946314bf ("watchdog: dw_wdt: Add pre-timeouts support")
Closes: https://sashiko.dev/#/bug/linux-f2a43bc3-4f5e-47b2-8d47-8fd4d6ed485f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/watchdog/dw_wdt.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index b9a34857810b..3bf3f54b9356 100644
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
@@ -363,6 +365,10 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
 	struct dw_wdt *dw_wdt = devid;
 	u32 val;
 
+	/* Pairs with smp_store_release() in dw_wdt_resume() and error path. */
+	if (smp_load_acquire(&dw_wdt->suspended))
+		return IRQ_NONE;
+
 	/*
 	 * We don't clear the IRQ status. It's supposed to be done by the
 	 * following ping operations.
@@ -384,9 +390,16 @@ static int dw_wdt_suspend(struct device *dev)
 	dw_wdt->control = readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
 	dw_wdt->timeout = readl(dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 
+	WRITE_ONCE(dw_wdt->suspended, true);
+	if (dw_wdt->irq > 0)
+		synchronize_irq(dw_wdt->irq);
+
 	err = reset_control_assert(dw_wdt->rst);
-	if (err)
+	if (err) {
+		/* Pairs with smp_load_acquire() in dw_wdt_irq(). */
+		smp_store_release(&dw_wdt->suspended, false);
 		return err;
+	}
 
 	clk_disable_unprepare(dw_wdt->pclk);
 	clk_disable_unprepare(dw_wdt->clk);
@@ -416,6 +429,9 @@ static int dw_wdt_resume(struct device *dev)
 
 	dw_wdt_ping(&dw_wdt->wdd);
 
+	/* Pairs with smp_load_acquire() in dw_wdt_irq(). */
+	smp_store_release(&dw_wdt->suspended, false);
+
 	return 0;
 
 unprepare_pclk:
@@ -619,7 +635,8 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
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
2.56.1.911.g883d8bcb20-goog

