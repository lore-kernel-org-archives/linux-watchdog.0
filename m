Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734235;
	b=lq6xqyZ5QTczPaMz/5hpmItPuC/EDwISyfkUhRaZu1VVDVTigdCJSCneC9MJLzbToYiW
	 5vcLcWQwZX7qsAM5BV1kYydOLNdEMkki7orzX9I9j551WMvhdEfCpyKhk31UQqEthJ1/4
	 B4ekKz6pupjF1Mjuzf8b0VPb6j3qtK9MDTzlOYT+muR4R8FHhkcwxXuuVNVSumfjxDw+7
	 iv9e3QkESRU/4OfCcDziUuO6AFuruEccfPEqI5/o7vIDvTLJtOq6oYO97v5mLaHeFRPuC
	 Z0rDVytEUJOMv20bx33V4wSetONYFy5q+uElTsRVBHzxSuFMqvS8kzjDz4BzVJmvYaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Bs/5pNCQCmCcpYYvr20Vj6OTBAfRG5IWzLgDbuA4z+A=;
	b=2LO/ftmLAjsiXeVngcHtNLfKdemDq4NTPn6M2ZKb+Y7+iT0Kb80cHAjajzrTQ8+WQjON
	 4VJYuONJndUYNnx1tGd9KjdFP8ZDGuQ8hlMCm6wj/A42zFkP4FJ1RdBHMMCnZmRUqupUw
	 iAH3AYwPRmCYSPBrB9ixocxVlipuy5L13ImbRGSAPq7BQ1nUbbxmWmy4nb4UQPujsdSB9
	 l5yTtGtpxVYhPNy9EJZH7E5F+2fkHN6JyHK4VHLbpyohus+NT8evDoc2SLocTuCCilkNH
	 stZLGcWkr/ZBVAXWUf6TevE1O16+F42nHQFU2F/Wfs/uO9PZvGMOcWexcOzEXVRPWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gCFS/HP1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396E8606A32D;
	Tue,  8 Dec 2026 12:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCFS/HP1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F16961F00A04;
	Tue,  8 Dec 2026 12:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734234;
	bh=Bs/5pNCQCmCcpYYvr20Vj6OTBAfRG5IWzLgDbuA4z+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gCFS/HP1DvxS0Kum57EKN2HpFlwStsPWpRZFbzGj5TpfG4HA4JASW71F9c4R07klp
	 13IO98BAE26CXWbS/WcqmKlzuTJm8M+fgqLhWqONAYYWci4sDt1wU/ddDRzNZQdFDo
	 Q3djznxe73PSZpAgtiq/mPPI48kL0jtAHfILTU+56QdBJbk1Ml89CbgO6RoLCY3PWa
	 Qsuv80Clp6vhLA2fkvRFS72Hq4xhIJfO8un2yx0qxiab5lYgH+bVXNZHrbPADg3s3V
	 GJgqMmOaACXWE0oN9q9/8sKND0BswJJjCex0CjUkwUJGvHLOAIjB7DqJupij2C/9CS
	 uuWoQWoe6Bm4g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Artem Shimko <a.shimko.dev@gmail.com>,
	Serge Semin <Sergey.Semin@baikalelectronics.ru>,
	linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
Date: Tue,  8 Dec 2026 12:49:56 +0000
Message-ID: <20261208125014.4059679-3-lee@kernel.org>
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

dw_wdt_irq() is registered with IRQF_SHARED and unconditionally reads
WDOG_INTERRUPT_STATUS_REG_OFFSET.  Because dw_wdt_suspend() asserts
reset and disables the clocks during normal dpm_suspend() before
suspend_device_irqs() runs (and resume_device_irqs() runs before
dw_wdt_resume() re-enables them), a shared interrupt firing in either
window causes an unclocked register read while the watchdog is in reset.

Track suspended state with acquire/release ordering, flush posted MMIO
writes with a read-back before clearing suspended on resume, and
synchronise with any in-flight IRQ handler via synchronize_irq() before
asserting reset and gating clocks in dw_wdt_suspend().

Fixes: 46a1946314bf ("watchdog: dw_wdt: Add pre-timeouts support")
Closes: https://sashiko.dev/#/bug/linux-f2a43bc3-4f5e-47b2-8d47-8fd4d6ed485f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Perform a register readback flush in dw_wdt_resume() before clearing dw_wdt->suspended
 - Pair smp_store_release() on resume/error with smp_load_acquire() in dw_wdt_irq()

 drivers/watchdog/dw_wdt.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index b9a34857810b..65829e4d48b3 100644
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
@@ -416,6 +429,12 @@ static int dw_wdt_resume(struct device *dev)
 
 	dw_wdt_ping(&dw_wdt->wdd);
 
+	/* Flush posted MMIO writes before unmasking the shared IRQ handler. */
+	readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
+
+	/* Pairs with smp_load_acquire() in dw_wdt_irq(). */
+	smp_store_release(&dw_wdt->suspended, false);
+
 	return 0;
 
 unprepare_pclk:
@@ -619,7 +638,8 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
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

