Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445423;
	b=Hr1GsUHN2k2UyMOUv7HHD1iUA+ER+5QdLD6rwvcmP1+DwechJt9zMhFkdTE7kRQWmWNN
	 xPmKIgZqGmbv0K/Iyx7EfQHcQuQCV8Q8ACbYdRat9bk4MBjfFIuerFkFNj9PcbkNY89m4
	 UzBVGzYRVdl5WeNsU9i37piifnI34nH5yBbzdJuwKMqmuilgE3fZuw6/vRq3HKlRfaNOX
	 Jhu9xWdBuZk4IGi/E0FIqs+xRH/EaQ3TAxjPlB9x7WjYH4DJjtRcDO4rj1hYnCXx3vChP
	 AM5DXFS40njDf9G+zMKFx5/JNh12nVF3UUFIkkO+R8UYYFzegtMm0cenuSZ9yozGOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
	b=TOxX4B/lARc5Ncp1s4KhA2/WeVTdRHe9ACmEmta7okFnlO+9IFX0MpjTrUWiCkHQGb/7
	 aOc1YJUJEGAMcI2EydbhPP9r7E+NB7UZvEN+Fkk3naXMpSuWrVRbKJlx0NURNlseKTKhh
	 FYGMlFK5ZatYnAghR9xkTjT5PgBM0LncnksrHKu3k8gEYK5mH9ubKnxxxzEZKK0TKR9za
	 9U0BAQv+0sdcCjUpz6taYo0m59dnnBYiXPsWVI1fqUFa0Ip0xMw7CzbTkA6gr95uwq7Re
	 6zY27M6PEo9l14RRc+dYHpwyQHPkcvV2XSiAMWMZZ5zL/smRDlOG1wCMjVi25EpWz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="UnM4sL/5";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CD5606A68D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 18:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CD5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UnM4sL/5
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so1955314eec.0
        for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 10:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445422; x=1798050222; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
        b=UnM4sL/5zB0BJtZ1opz0rE0PoCPO3CafOWLxx3akE1y9thVBWXlG7Xepr7GI/s72Iz
         yvSOBtTm76ruGBojwR7niI6CQQ2zjuABzBvhN7XbN/2z5oZezpqka2UZ41tMZHDpjuj2
         Rd6w7j/fCXoukupKSbxrU0OHfFNQUKwlc8D7u8bT9biNaJS7UIi3MfVuEL2VV7BBO2iA
         Sep7la505e3tkLpvV2Xz58XY1bHWHPdiGu6Id4WK4jdGOFqWhCBvX+n2rMKC5COalfQb
         3ZXx3dH92rh3A4HjTToY54ASMGKG5yiFkEPdgmErgK+uWPXWfbFrbbTrC+YRf5dmDrJL
         cYXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445422; x=1798050222;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
        b=Dv8BtKjK9n+0OrRcFMHzHI+eBJEILS+mPPG5yhm+QIIAGqsRc0vku3la/ih7XWe3VN
         k/rd+Iosho2lcZwygKmt8paVqfIwtDOrtmKeIrHbNRRhjnOALl04Z/8mWaBF5uQ25sKr
         ZQLfq9H90ikbWiEaWpqcaY512labmcso3nYnMllZaQoCkytElp2TO44m/XWOd8IH3Qev
         uM4f7tJLNz+8PKp8Q6yR7QDr+W2YpUzYkJRNAYL3ekwtUlaBEFiXnRrPbWkZHHoE/Qii
         TAG7ebqr8m9WOOWKOitMUUINSr3BBasqPxAralVjXcMumeqaaIKKfvTazuqGZtJQB61U
         FUgg==
X-Forwarded-Encrypted: i=1; AL+hErGN8gK5YU9vapjW7zq9msdeJApRYqvnNYQq0+lQ5rDLMRqSHsgS7qVPxqhcekXDxwziQYgscxrVc0nETZtctw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF91seU06lX00V0duNKHSNmaVRlcpQeiHJimsxxtg+zMy4eDiE7
	kK+M8w+6KXva0TqoykbdW+9Z+mOHQnZ/qZHARjslhtZhSbIkN4/d6yjOU3C/NRzpa+MmHcV3UEl
	a6jjzcPTLuA==
X-Received: from dycaq7.prod.google.com ([2002:a05:7301:7e07:b0:389:c27a:e557])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6c20:b0:376:6530:248f
 with SMTP id 5a478bee46e88-38a60d2c14bmr2027781eec.24.1797445421453; Wed, 16
 Dec 2026 10:23:41 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:35 +0000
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
Message-ID: <20261216182337.2106581-4-mrungta@google.com>
Subject: [PATCH v5 3/5] genirq: Export NMI APIs for qcom-wdt
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

Currently, request_nmi() and enable_nmi() are restricted to built-in
kernel code because they are not exported.

Export request_nmi() with EXPORT_SYMBOL_FOR_MODULES() restricted to the
qcom-wdt module so only explicitly allowlisted modules can promote an
interrupt to an NMI. Export enable_nmi() with EXPORT_SYMBOL_GPL(), as it
is a thin wrapper around the already-exported enable_irq() and cannot be
used to enable an NMI without request_nmi().

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 kernel/irq/manage.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index 365cf3bd257..9e7a6b40802 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -834,6 +834,7 @@ void enable_nmi(unsigned int irq)
 {
 	enable_irq(irq);
 }
+EXPORT_SYMBOL_GPL(enable_nmi);
 
 static int set_irq_wake_real(unsigned int irq, unsigned int on)
 {
@@ -2352,6 +2353,7 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 
 	return retval;
 }
+EXPORT_SYMBOL_FOR_MODULES(request_nmi, "qcom-wdt");
 
 void enable_percpu_irq(unsigned int irq, unsigned int type)
 {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

