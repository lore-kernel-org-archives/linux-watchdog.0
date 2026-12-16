Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445426;
	b=cfOF2QU7Z7X2JGNOd/roDDu19irWexh0QTADjXcHev/uT8Dr8YGvSJU52KwhDLpH7HN9
	 BdeXK62+YfkM1G293gjWE69osh6RH2tR0yu1MmDWdIFLIDEIAV9LEwRaRCn7QRwg71pBP
	 uN4gmg4qaUZsIFl7kW1AiNP6yFaT1vxZdlwJ0dJrfYEuO4Drw2j+oBiphDqoS+BYutXNk
	 rVKRDG7Oz+IoxwHz6zmwHE6/Xk2AG19Ky6GVdoW5MYpFgnn5aH/UZAUEJGDbScN8gr2sp
	 A7YjH11mdeIUq1NJjEQheBxVDiU4Ku6OKlI8eVYGu7mc8ou8cu8zXsKD38ErEjt1oRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=STawnH6pvzcwOaUR9SFKUiVgOV25ef/xCrSPzL45pDs=;
	b=ZE/fnQxiRzW3y842jZkLyONJ284PCqg/UgHm4ZjHsaeGa0GWrsUZNKB2xR/ZfmXpShF3
	 Fh5iguW/1RRKjxPQKpFdIoUvuZt4E/xf48tWaojtlKAbxDcoA3cqyOCufUPQ+ycMEJLf+
	 WIHtPRElt0coDgg/WbJXiq2KuftwU4nnrF9+cqBXga/FzACzDQqQT/ArhUnOdQ1+ht0U0
	 DiV/EkMRTlkpWODryjfuIM+r12LF7WV59c+dWudmaRteKv9LHV+5HXQJQhYyAVHdDOTxY
	 VkydQEH1iSxswI/QpAt6Pa5Vb0Io9MzyAbbEu+DFoqfbmT8LkbvgW4KEuPT/KAGQ24Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vl926S0m;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6633C60A2601
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 18:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6633C60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vl926S0m
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4c89a0f0972so1175031fac.3
        for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 10:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445424; x=1798050224; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STawnH6pvzcwOaUR9SFKUiVgOV25ef/xCrSPzL45pDs=;
        b=Vl926S0m4tFQQgImspBMW6EsftiKN4lUTqMPSep0xmjHdhxDRVwKyS32cvK8xDGJiB
         92rK1XemdhBNOipFpWgiWIhMxsaCVaS9jIzEKCoOJ/wYEmFGUsFQA9yza6Ow52l6O7QV
         zDjIJohqelUGtMN8cgqw1ejbiBGIGFU3eTGtn3YPUagJY18HKkZAC0LGec0VtOGXS/0R
         8q6r9IGayGjoTn63or+VonzUo5ElE2aa/RwgExys96edKpftRbn0EeFyNpbw1fSUzF9c
         +Tr+QshIPOF7/gBfHl950WlFoZZRC1QF+DEPYOHYfIZuf9VHiHvA9hdmUZ/JhCzxbmGo
         e8BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445424; x=1798050224;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STawnH6pvzcwOaUR9SFKUiVgOV25ef/xCrSPzL45pDs=;
        b=G3zhHnW0nqT605U5KmGrpp0bKCWro6bfoPJ5Qd39eu/IsPtKchV/Q8bwX0I+gwTLak
         fpTVTJu9pzl6nhn6qUDe0lpIzFw6t9AwyWNeiwvzaPxsRIS5NjSJVeoCGlBIz/g8Azvv
         b7/w2p5cZbKpkJ/P7XLWmxgpb6JbQwk15XxPdqC2yYweHBUGt+nK0UsHD0b96/HJ78hU
         rr96pME4y7v8IvEj5K5kukumbxz23nd+azGp6x0yV6z1r2cgGHYCW/T9DO2H2KiXl7rS
         cPKLYw25tcEXd+oB3By5dzmtpxChynaZAonTyG9eh790Ltut2WHObSPmZzy4wq8Ti1gM
         16vg==
X-Forwarded-Encrypted: i=1; AL+hErF2CKQ8zlhYE0gPEFASqpufRejoHSc/G19Her2g7MTJAnhYOSklyTUOYeGS9N/U7FDupzBrKcnddhfOtmLiag==@vger.kernel.org
X-Gm-Message-State: AB4q+uEESjpWq7T+L7heNA7a7KBN6MSngRQ9G9GFxV/Wkuek3CQ4qxPD
	seJnlYBeL8+ZqRI4NuU0CtoWx7JnmZvpqWFfpqqV78fp9seSEof/tm9g5xUndoxAl8V/c7NZbfe
	uP51gboMbCg==
X-Received: from oapb43.prod.google.com ([2002:a05:6870:392b:b0:50a:bd22:c752])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:be95:b0:4b3:fa1d:d8ec
 with SMTP id 586e51a60fabf-50926b493edmr2927905fac.24.1797445424146; Wed, 16
 Dec 2026 10:23:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:37 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-6-mrungta@google.com>
Subject: [PATCH v5 5/5] watchdog: qcom: Register pretimeout interrupt as NMI
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

When a system is completely unresponsive due to an interrupt storm or
deadlocked CPU cores with standard interrupts disabled, a standard
watchdog pretimeout bark interrupt will fail to execute, preventing the
pretimeout governor from capturing CPU backtraces before the hardware
reset bite.

Attempt to request and enable the Qualcomm watchdog pretimeout bark
interrupt as an NMI (or pseudo-NMI). If NMI registration is not
supported on the platform (e.g. pseudo-NMIs are disabled), gracefully
fall back to a standard interrupt.

There is currently no safe way to synchronously disable an NMI, so
there is no safe way to remove the watchdog device or unload the loaded
module once the NMI is enabled. Make the driver non-removable (via
builtin_platform_driver() and suppress_bind_attrs) while keeping it
buildable as a loadable module. Although this also makes the driver
non-removable when falling back to a standard IRQ, this is acceptable
in practice because qcom-wdt drives a fixed (non-hotpluggable) SoC
watchdog expected to remain bound for the lifetime of the system, with
no production use case for unloading it.

Register the interrupt at the end of probe after
devm_watchdog_register_device() so there is no failure path after
request_nmi(), and use plain request_irq() in the fallback path for
symmetry. Set watchdog_stop_on_unregister() and stop the hardware
counter if it was already running at boot so a probe failure in the
fallback request_irq() does not leave an unmonitored watchdog running.

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 drivers/watchdog/qcom-wdt.c | 36 +++++++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index 41a22046b02..32a6a743444 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -259,7 +259,7 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	struct device_node *np = dev->of_node;
 	const struct qcom_wdt_match_data *data;
 	u32 percpu_offset;
-	int irq, ret;
+	int irq = 0, ret;
 	struct clk *clk;
 
 	data = of_device_get_match_data(dev);
@@ -316,11 +316,6 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 		if (irq < 0 && irq != -ENXIO)
 			return irq;
 		if (irq > 0) {
-			ret = devm_request_irq(dev, irq, qcom_wdt_isr, 0,
-					       "wdt_bark", &wdt->wdd);
-			if (ret)
-				return ret;
-
 			wdt->wdd.info = &qcom_wdt_pt_info;
 			wdt->wdd.pretimeout = 1;
 		}
@@ -355,11 +350,37 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
 	}
 
+	watchdog_stop_on_unregister(&wdt->wdd);
+
 	ret = devm_watchdog_register_device(dev, &wdt->wdd);
 	if (ret)
 		return ret;
 
 	platform_set_drvdata(pdev, wdt);
+
+	/*
+	 * Register the bark interrupt at the end of probe after the last
+	 * failable step: request_nmi() has no devm variant or safe synchronous
+	 * teardown once enabled. Use plain request_irq() in the fallback path
+	 * for symmetry since the driver is non-removable.
+	 */
+	if (irq > 0) {
+		ret = request_nmi(irq, qcom_wdt_isr, IRQF_NO_AUTOEN,
+				  "wdt_bark", &wdt->wdd);
+		if (ret) {
+			/* Fallback to normal interrupt if NMI not supported */
+			ret = request_irq(irq, qcom_wdt_isr, 0,
+					  "wdt_bark", &wdt->wdd);
+			if (ret) {
+				if (watchdog_hw_running(&wdt->wdd))
+					qcom_wdt_stop(&wdt->wdd);
+				return ret;
+			}
+		} else {
+			enable_nmi(irq);
+		}
+	}
+
 	return 0;
 }
 
@@ -404,9 +425,10 @@ static struct platform_driver qcom_watchdog_driver = {
 		.name		= KBUILD_MODNAME,
 		.of_match_table	= qcom_wdt_of_table,
 		.pm		= &qcom_wdt_pm_ops,
+		.suppress_bind_attrs = true,
 	},
 };
-module_platform_driver(qcom_watchdog_driver);
+builtin_platform_driver(qcom_watchdog_driver);
 
 MODULE_DESCRIPTION("QCOM KPSS Watchdog Driver");
 MODULE_LICENSE("GPL v2");
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

