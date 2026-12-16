Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445422;
	b=XFGlDTJQoIwX+F8AkmWSYrZkDELiSgsoHWzY833pErluDI+b+MgrPtCQX/cdtGDjpHBZ
	 CtsruLWktCiOHTI3FxnSXhaAEn1S1g2YuyUmktlXYaNEjZD+xNThhKOBX1Wb5jw2/QWa0
	 798JfHajTFELCB3PPFNg/xE7uXcqgQa3ZN+kEK0dRUoDvye4MsE450EcjSKgVKC8SkdMR
	 0IjVWstUeqt/ZBjEGarxfFrk3LaLSAIZllWBSPHYa0DalCY7RtlZBVcHy/v27/Y9ptTuj
	 UZZOGWjwD+as5LJGAn2QnTU1RE18KnIBomRtPvVjdFB3qtgWCqEWcuANMKj+4CdaV6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iptBMjtV0bqO63ACrUaVv8pw/j8GgrVmh2opoeHYqx0=;
	b=UC9G9p+CgaUcHQUwEBgl4/WCLzOMeVi7lbXHABmBXcplYOvKuyBXDIU7hAheAiOzlZty
	 T/eVHl73Blh1iPQPAO/oC3hdug6vzzPYMU0WcD8Y3qURomhgE76Ll8hbfQGoa4pZ0wK97
	 riUvfSCDWFrelVDrjogHO6pRSg0p6DoCKsxywCNyMjDCtv91AEuEmInN32AZ6GiBEofyH
	 U9w7MHqNUf8OcF7kfau7JaO4zs8tjmPiTFQlKThmzmxCyfnWezfuNpj8ruYe1tHUA9p7u
	 /9oq13SxuirwAtCaBOV4HyofEKKMWqh/oYUW3v5m5jvjYc8UT82lOzezSwE7EigBvDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F6r44vqd;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D640606A334
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 18:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D640606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F6r44vqd
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b620482f57so1828136c88.1
        for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 10:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445421; x=1798050221; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iptBMjtV0bqO63ACrUaVv8pw/j8GgrVmh2opoeHYqx0=;
        b=F6r44vqdAHdbieM3nlj+CU1LAz5LhgwjF3tdjgu/6NNNqZPQA7EgtqaRHiw0xuPP3d
         VwQ/5c6iULzHIvjOxpqDbJ0ZyopT/BLywrNC8ko5NzE4FmcMbNQhaTf4kvBOY3gWMr1c
         t0Ev7zP/R0kvnsms2L9WjaCwmxonmkFepu9BJP95sH5ZSF1wsqsXB2bV/xRlsEmIW2O3
         43B2oytWluqKUI1+M73RL1cxfcGDew04LoHRc31tpJZdsIhEZJK7GRUVdjBqsazXqAgi
         TDIQMUnbxOEABpzv4hgz4A3FhyMgPmarkkIRQ/WVZ3cmqeBWckoCGTnCEbPQiXK2nS2K
         zOpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445421; x=1798050221;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iptBMjtV0bqO63ACrUaVv8pw/j8GgrVmh2opoeHYqx0=;
        b=FFf4Mr6Fr9SU4lGI2ngfmQQSbytYMQSZz+DUaCH+A+JC0HLh2l4ChgAJuVaUfzMsHp
         UnEVWec9MZBNULEGn+rR5r0HlIcbQz3l/jFUlZqOGumf294vMwSxxtekDTWYGA9zZh28
         slw4yreRKqo2/ULq2GT8yP01R0xjn8IdaC5iEusfNycNYI3GKMd7J4zZZnPtvAICwFaS
         ZS2QO8M8jNUiXB1XaAdPsoMA9l/IquR9kywnUkfCeAqoHIsxsQzBL34IDOENoTgsM4Mr
         qge8CVbnD7DbHWwFgvBba9OuKv3wepHo1DufM2YQaXgdDBRyf45RuIma08AOblAgCcj3
         8aTQ==
X-Forwarded-Encrypted: i=1; AL+hErG/fpqvA5gRUZ8ybCDi7HMezJsUpZCTwYuSHseeBF5Lgx9dNehAQvhufFMyLWtJMhJVvx7obwEa42afWKfYBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGagEiNxxkqW+fdIFsHwqYYfhb44glDnKirpC7qMHjmqnjaJ8I1
	miIta4EcapKUf4qBKDGLiquf1K8FhOJj3m6QKC/KBH0pjH3nPguDT0ksXGv8h6ogo/AkRImLS0n
	CoWe5BGCIYw==
X-Received: from dlbqd24.prod.google.com ([2002:a05:7023:b18:b0:1b0:4179:ee84])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:281:10b0:1b5:8f84:57c1
 with SMTP id a92af1059eb24-1b8ed824bb8mr2741242c88.21.1797445420358; Wed, 16
 Dec 2026 10:23:40 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:34 +0000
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
Message-ID: <20261216182337.2106581-3-mrungta@google.com>
Subject: [PATCH v5 2/5] genirq: Allow global interrupts in request_nmi()
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

request_nmi() currently requires IRQF_PERCPU and forces
IRQF_NOBALANCING. For global system-wide interrupts (such as watchdog
pretimeout SPIs), forcing IRQF_PERCPU prevents CPU hotplug teardown from
migrating the interrupt off an offline CPU.

Drop the mandatory IRQF_PERCPU check and stop forcing IRQF_NOBALANCING
in request_nmi() (existing per-CPU callers already pass both flags
explicitly). Because NMI handlers leave desc->tot_count zero, check
data_race(irq_is_nmi(desc)) in irq_seq_show() so /proc/interrupts
continues to emit per-CPU counts for non-IRQF_PERCPU NMIs.

Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 kernel/irq/manage.c | 9 +++------
 kernel/irq/proc.c   | 6 ++++--
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index ec3ecb0e48c..365cf3bd257 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -2280,8 +2280,8 @@ EXPORT_SYMBOL_GPL(request_any_context_irq);
  * An interrupt line delivering NMIs cannot be shared and IRQ handling
  * cannot be threaded.
  *
- * Interrupt lines requested for NMI delivering must produce per cpu
- * interrupts and have auto enabling setting disabled.
+ * Interrupt lines requested for NMI delivering must have auto enabling
+ * setting disabled.
  *
  * @dev_id must be globally unique. Normally the address of the device data
  * structure is used as the cookie. Since the handler receives this value
@@ -2304,9 +2304,6 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 	if (irqflags & (IRQF_SHARED | IRQF_COND_SUSPEND | IRQF_IRQPOLL))
 		return -EINVAL;
 
-	if (!(irqflags & IRQF_PERCPU))
-		return -EINVAL;
-
 	if (!handler)
 		return -EINVAL;
 
@@ -2324,7 +2321,7 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 		return -ENOMEM;
 
 	action->handler = handler;
-	action->flags = irqflags | IRQF_NO_THREAD | IRQF_NOBALANCING;
+	action->flags = irqflags | IRQF_NO_THREAD;
 	action->name = name;
 	action->dev_id = dev_id;
 
diff --git a/kernel/irq/proc.c b/kernel/irq/proc.c
index 0c0df16de58..19b344db1ea 100644
--- a/kernel/irq/proc.c
+++ b/kernel/irq/proc.c
@@ -559,10 +559,12 @@ static int irq_seq_show(struct seq_file *p, void *v)
 	seq_putc(p, ':');
 
 	/*
-	 * Always output per CPU interrupts. Output device interrupts only when
-	 * desc::tot_count is not zero.
+	 * Always output per CPU and NMI interrupts, as NMI handlers only
+	 * update per-CPU kstat counters and leave desc::tot_count zero.
+	 * Output other device interrupts only when desc::tot_count is not zero.
 	 */
 	if (irq_settings_is_per_cpu(desc) || irq_settings_is_per_cpu_devid(desc) ||
+	    data_race(irq_is_nmi(desc)) ||
 	    data_race(desc->tot_count))
 		irq_proc_emit_counts(p, &desc->kstat_irqs->cnt);
 	else
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

