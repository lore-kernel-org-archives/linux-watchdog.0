Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969952;
	b=Kzdew82U0VMbY4LkRee2g0kLt9NchBcIYSzESfMvDA1dXlqKSnTyFuY4RXXXMir1i/e7
	 kLSA23525DmFMIka/muMeXdGha3Pi/PG/+3FYkobYdMqU7DdlXJdLc/FTevmkMAvHF8Yn
	 GEhyCQk0Dyj61XiocThrQTlATNTcT5EMY7d55OwawDsZs5EnXags8ww7OKEFSOdCnX94+
	 WIhnyMHoUaxbG97SjYkBBvEySfM85icHnqvkB0jQn08tUehCnlJ6sq3RsX9LuC8KKOCQq
	 qu8wCvaXYnn8rFcfFlBEtaFqSe9v4te4f3+2GKdSsGhGfrTN770A6r7wbZAOjcGLxAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6ha/51CaRlJyQQ4bAeyTPWyIBXLqIVa/j4yODsqf8M4=;
	b=dTsgjDLE6XGXwMxa6LNQb+e7EcBz8DJ+xOxQU8+CrLrfYxO5URU6tRlpQ5OCd2ECWkzh
	 M1+KeRujbp8s1gdcoFZ4Gz8ejluBvDnTpQ1tDKD/KdXIv73lshjWMlceJOKLEPL24G8op
	 bG4tYW1fg3fr36uDQjWAPIWJqtdzQcANpqHuMSbheNqtl4BQJ+M7mDDhpDsJlPvxbIktV
	 CJVq1LqU2tCnue1cOsffAqGZcG6PGSqWTdzCJUu4Ui/RmL05SASa/xMdvebH8gC2NZMo+
	 W/81u3c4+1FZV5kxGqG0Y9nRb+Ic4PQUHg51Kz/r/BqNrTT6Srg6bvTJF5KPhCMW1vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJsQ97QO;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56884606A68E
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 06:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56884606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJsQ97QO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389abda70cbso504424eec.0
        for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 22:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969951; x=1797574751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ha/51CaRlJyQQ4bAeyTPWyIBXLqIVa/j4yODsqf8M4=;
        b=gJsQ97QOuGHOfDTpk89CQXEmq9oUvuwJ2LB+U5OJHHfP4ue3ozDHbJr+XLZNSlteyM
         j3FacjPH1j5bKSbQib7azoCQ1GC67HD642lr828cdx7ekJxf1dh/Mgtw15fbbjbhTpnR
         W8DIvkrsisQ0f7+pFjgaiQZBKYFaxB3RSqSre2Vs5Ya84vzcq/1WKd1s8pL1iP57Beu3
         UqnqtpbaXsFcB1rs99f6pViKJJw55SpWGm2WR2G1Tkg/X89J2+2km/dH4fJ5MkuqTrUO
         8hiR04it0KyokwSnoNPd5NTYmnoKLCPr9oVeZ/3kVOePCoJFxJPsNn3IuhamH48d86aH
         K1vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969951; x=1797574751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ha/51CaRlJyQQ4bAeyTPWyIBXLqIVa/j4yODsqf8M4=;
        b=yvZ/zYAZYeqy2/quUcgcNjj0nddWOFzDlT1Msa9FyDLWCE7tlhbwVDVeI5fwJ/fhx6
         xMwSQolJ3jWe+fn1l2Dat0VOeG9RZE8YqvQqCjK7iPIoqOffzazOw+JHXuA8iAhjj265
         mqF98Sfju04QDII2OMHTibag0a7IBQ6Cd686bKBh18vlnqQkl3RhaZa0VGDQeFpF4GVa
         Ffi/xeqHiGwOh/A9tseQ9OMHdQ8FOlSjBuKpOEohs3GInBDXlrZ3ZVj5qj+hoJNRo3WW
         L7qp05XLob8M+CaEztTMTnJcqQA70y4ssLUdzPDWY+5hCjc7odQFeYPYPvE2828S5pZq
         7+pw==
X-Forwarded-Encrypted: i=1; AL+hErEGqb6IO/E+agDmGL7dSoWAKiGvQfXM+BjiDSTHP3TXmrCdTo8+VWCoRNKn6IoEw2cxgPeEP0RUgcb5b5jEFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzVEIff+hD83+479MU4tLOLavUexUY9zHg1Vj8wCNZmH08Yzgu
	xBvKxMDlptmZPAcygIt0gVphQI5ysjcL/HMoYz0bbxHkd7rxUiUiInpW
X-Gm-Gg: AZFdTZftNDAQnvsVyvuTmKkrJCn9sWn4wglzNH71ci1zhwGzrBCARBU7jZtP0OcSyKi
	g/Keq9BjNtV0Sf/leT7UdfyRDGPRe6rPjWqNMae8Ln32KPF5vt6gFlBCP8QfzGwkXFKKvHAbePD
	l8GFhUOy/LZhqsl+j0K+3kLWrf569IY5BIGDxYl3q29UJFGTeSxEc7LI0eYKd2ebhlsXVCt8lw+
	ukgMt/GvqHgvyWj25laHRPEzgmxan2TrPcyLJ/ONYvKooYRI1zgQwCyCRgzqFVYRBmrUZdsWTW7
	V82DH0ckJSKUyRQ7l4ZdR6rNzIq3nHggCU79gN5vzuq0EJrhhXPeD7Vi22TpyKt798Tuqf3qk96
	rPwBLADo1j+XLUZxYmw8q3r+kHN9aWO4QFJspTIXYxoBizq+setSP04RjHuMxyGRlmXSbqHbuDl
	/aacNcGK4MzfHQsiEYIqz4nGldwPR7yPeM3fPzOkC/8AKC+xrgI4qQATuBViq6vaM0Qp0gqybN4
	sckFCol7O7FPUMk5QXqRsbP7c2VixBoKDrMipm6hawtAC+zxcWE5jF9xTlRbM35//Wz3yY9OVr0
	CP96+9yTYeanMx/xW8nw4U/4XvGq3VVVpJXOZuCWrbbvf90CZx4fgMaTXL5lCOthASFVzO2Epq/
	QwUK6RRYHVrYTf2zOzJRc+gG+HiiQLZeSKS5wDGYY1x9fK2Xk+RDZsrVZs6rhBC5Sj8pEka1f0r
	iTz73eSx+/CefKiOoHJpBnK+H8EscrUkpeA2XYA6s+deepV2rExFrlOH9crdI=
X-Received: by 2002:a05:7301:10c4:b0:387:5b34:9388 with SMTP id 5a478bee46e88-389e36b27a4mr1679193eec.40.1796969951333;
        Thu, 10 Dec 2026 22:19:11 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460535sm2430328eec.1.2026.12.10.22.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:19:10 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jason Cooper <jason@lakedaemon.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v1 2/5] watchdog: orion: arm the pretimeout timer only when a pretimeout is set
Date: Thu, 10 Dec 2026 22:18:33 -0800
Message-ID: <20261211061836.888341-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211061836.888341-1-rosenp@gmail.com>
References: <20261211061836.888341-1-rosenp@gmail.com>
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

On Armada XP and 38x, TIMER1 provides the pretimeout. The start and
ping paths load and enable it whenever the pretimeout interrupt exists,
including when no pretimeout is set. TIMER1 then gets the full timeout
and expires together with the watchdog, so every watchdog reset comes
with a pretimeout notification nobody asked for (with the panic
governor, a panic racing the reset).

On a Linksys WRT3200ACM (Armada 385) with a 5 s timeout, no pretimeout
and reset output disabled, letting the watchdog expire logged
"watchdog0: pretimeout event" about 5 ms before the expiry interrupt.
In one run the expiry interrupt was lost entirely: the pretimeout
handler acknowledges TIMER1 with a read-modify-write of the
write-0-to-clear status register, which also clears an expiry event
raised in between.

Load and enable TIMER1 only while a pretimeout is set, and disable it
otherwise, using one helper for the ping and both start paths.

Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 39 ++++++++++++++++++++++++------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index dacd29b43fc8..7f88783594e5 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -181,15 +181,36 @@ static int armadaxp_wdt_clock_init(struct platform_device *pdev,
 	return 0;
 }
 
+/*
+ * TIMER1 provides the pretimeout. Only run it while a pretimeout is set,
+ * otherwise it expires together with the watchdog and reports a
+ * pretimeout that was never asked for.
+ */
+static void orion_wdt_load_pretimeout(struct watchdog_device *wdt_dev)
+{
+	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
+
+	if (!(wdt_dev->info->options & WDIOF_PRETIMEOUT))
+		return;
+
+	if (!wdt_dev->pretimeout) {
+		atomic_io_modify(dev->reg + TIMER_CTRL, TIMER1_ENABLE_BIT, 0);
+		return;
+	}
+
+	writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
+	       dev->reg + TIMER1_VAL_OFF);
+	atomic_io_modify(dev->reg + TIMER_CTRL, TIMER1_ENABLE_BIT,
+			 TIMER1_ENABLE_BIT);
+}
+
 static int orion_wdt_ping(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
 	/* Reload watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	orion_wdt_load_pretimeout(wdt_dev);
 
 	return 0;
 }
@@ -202,17 +223,13 @@ static int armada375_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
 	/* Enable watchdog timer */
 	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
@@ -232,17 +249,13 @@ static int armada370_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
 	/* Enable watchdog timer */
 	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
-- 
2.56.1

