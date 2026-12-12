Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068944;
	b=S0mjcIA9+uRIxgjxJgz3yuXPl3P35EoljqY69bmgSG+povyjEbetRWz6cDJerBTLm2KT
	 EpNXQ2Jllq61fB1vxCiUpeY1Fp8NPkakHr9agMxt9EfZG6ApD+q9d5ZTIvuUuW2/wTGbP
	 fMR3RYaip4eaiY77Fv+DscImy5gfhz30+NaHEO6BzrbssioYec5aievticx+cgKGv53KA
	 mWMJGQvq2GMVJEHuEPlT3mX+A63XR+XBJkB3fbgdvtQ6gskspRk9rhmdt4T4o9WBJ7oI7
	 8GRcKmE61KSeO+TINKXf60fT2Q2u8+zMTJYBhOp0RmvgALFj8kgMvV3Ogvxc5W/b04g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ANCq9z2XZvXvGQpl6jyhM7SfKE76fbvsIWBkjfrZ/xs=;
	b=oDZOPP0qfPxoISRYxS/S1BU9cu2kjKAb+ZVZhxlty2bi1dpt+chnHWwRbEzEOhb75nsZ
	 xMvPTqnBhgRDK91yxDlvK/VJ2yMvtScid/SVZcuhoWeveNoUt0ylkC13TJt0RSq/hVIAS
	 rkg/Of7T3eUXwNKERaPIeVTHn+VXHGJCK6lExIZk6elhYrQsaxZxk0gRcYhW36LHskK2J
	 f7sTV+ElRo+XINuySpT32dM3P1mpNMHK2InT6kQW1LZnGFmvSYC2qvciXgLTBbzfzTxxp
	 z3bKQFg08rZ2gNRdHFFYfApDnlzatW+qKTlEhCEJE0edlnhmJrJ9OjoY7aGlP0M1dNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gl27XI/y";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8A6606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 09:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gl27XI/y
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso823406b3a.2
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 01:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797068943; x=1797673743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANCq9z2XZvXvGQpl6jyhM7SfKE76fbvsIWBkjfrZ/xs=;
        b=gl27XI/yINiomrB3BeBgdxZaiIQhVqb3rCsFfn4RXmfcqo6WBnDN6gRzfbeDFRQ8nq
         j+HqW74iLpxUwTukTZgcskjhdZQX4x3bV1okbplRMX7Q9H6HhUQL329W0XmWTl4Ys3Wp
         w/f8V/x1aSOQnMEXdyRU0yvwy2E9Xyvv/kc44xhq1QFSPOXSVLjD9/hVrJh/SNN5fNTS
         Jk1c0ljWvs3K6S1Jmjhd1gYIqa+8ybPj8i0V7j9bDpFqdj+sBJcZD/NeEV98fNTFNmNy
         3ERDFU0kM//VT5VNXS/qrHCPs/+OMmg90/pejfU/25W842IenF++lf+LzLm5tURlaHMg
         zgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068943; x=1797673743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANCq9z2XZvXvGQpl6jyhM7SfKE76fbvsIWBkjfrZ/xs=;
        b=oxrcdR9tzXQEgZKxnIHESUoCShTneX5aqkOmoSbhapTMXN51hCl+clNaWzvTMekY9b
         V8tSs4DPPF/FmA/txIFs5fZFXKEt1VtH3H+X/t3bjveaS2zK+ELq+EtosJveo9ecAvOV
         6Vz1NJhLQwvIH0KuI0BtWobaMRUMCc6GwlrTHsjxTvAJ7rJDlTEZchKECMdIuQlvGlFA
         K9Ye0W0KC7PWY7OPLT0Zz7NwSdESTAM/tYhyBCREcH21ZJ/AL2IA/C7emqwZSLVPzMVz
         cMO+weVac36FHmMtJ5XI3cJMUuJ9WCB3ODByEvdUC5BdBwobQBi1ov9j7aOJaiGZ6RwS
         H9sg==
X-Forwarded-Encrypted: i=1; AL+hErF02RcePgONms67s904W2yR0Wzqg3hoOojmJ4Yzh4ap79SXyjJbm7i2CHRrRGKUe+2hgwzSB3nD8kU6glGgag==@vger.kernel.org
X-Gm-Message-State: AB4q+uGG85+A1BEJrMFp4qLdDdSJnW9Rq2oWP7wpXUD3m6cLC4jNFXO8
	+jZN2wTE/JorKg8F1nev7x8NUadgWzwVfH6JhIh17aDoLO2yql2G0awm
X-Gm-Gg: AZFdTZfIyW2KpCx/o0k/un7WvGZqfpM3NvQF8JBs8AUaDBMnmCT0JLULZ613HXa2SMD
	GkFnwrYXwGeh0et4u4tDt0C3DscnGQY7HLieNxKJLuN2R+5pnVpEws4lCTPYRwRSQuEFBkxP3XE
	pcZejWX7n2syqEkavWCTJdZvCVanUQXiIUCcQAc/1lc58A+30sQBH/cv26gLbrhxNKvxUCsutID
	YyIKQMVXhzyLIBfls8VcwQDTxXKRuWVQFe/9r6rWZTzWjcnzgc2pn7fJThXrxwg3L1JqVnJVoqz
	PovAQaqjt0ZsY1b1GbOaGlw9rq5G5Ke1r5vFQAV5l5cS0yORSD0eiLWWR6L2jPo4VTjOJAEdvsG
	BHP/x9DjHa99YxCSrSTHFPqLbbQMJ54weqyu/x3n9JqoOLaYIdQ8BHakwn3mNqqPNGrGSChIHEt
	VRv8Cxr6ivrwWHTJHGsu1dS5iCqzko1/FDglB9aAI3dK68kDH2hza50Z6tVyQZJm6+Rmlvijvp9
	R5bDh3tmm1QH6iY8uSI0LgmvKxE6agnnJIAx2oB2/GRiQ4ZdnBJgU3D1RzRmhSdj0ruE8dClKQ/
	Sp33XaOhSCQPiI1ls2e29YQmQWG5Cp/X/PdSruas9oT9M/8p0CqTHgxkpC6IrHgFmB+jaunnk5T
	CYu9ZTgNEzn0p1OS7Im2todYzhoB3YeUu86O6/0vPrqAxTfcC7GKU0fuXceQxK2dWRWEBBdMs/o
	3bFlZQ29y//Apxdio8b9/Ig8YnqUXNhN5RAIEiRXzbGPNpf9Q1wdJSQz1+kyw=
X-Received: by 2002:a17:90b:2e83:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b8e0696f68mr957974a91.25.1797068942902;
        Sat, 12 Dec 2026 01:49:02 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm7636075a91.16.2026.12.12.01.49.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:49:02 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 3/6] watchdog: booke_wdt: use seconds for the timeout on 4xx
Date: Sat, 12 Dec 2026 01:48:42 -0800
Message-ID: <20261212094845.605218-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212094845.605218-1-rosenp@gmail.com>
References: <20261212094845.605218-1-rosenp@gmail.com>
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

On 4xx the driver passes the timeout in seconds straight through as the
TCR[WP] period index, so the timeout is 1 to 3 "seconds". The 440 core
manuals (PPC440x5, 440x6, 440) define the periods as 2^21, 2^25, 2^29 and
2^33 time base clocks, and the board resets two to three periods after
the last ping. On a Meraki MX60 (APM82181, 800 MHz time base) the
measured periods match: 2.6 ms, 42 ms, 0.67 s and 10.7 s. A timeout of
"3" is really 21 to 32 seconds there, and userspace that asks for one or
two seconds gets a reset within 0.1 or 2 seconds. procd asks for 30
seconds, which fails with -EINVAL.

Convert between seconds and periods with the time base frequency. Use
one period as the hardware timeout: the watchdog exception comes one to
two periods after the last ping, so a ping within the timeout, from the
watchdog core or from userspace, always comes before it, and the board
resets two to three timeouts after the last ping. Use the shortest
period whose hardware timeout is at least the requested timeout, and
report the hardware timeout as the timeout. Set max_hw_heartbeat_ms to
the longest hardware timeout instead of a maximum timeout, so the
watchdog core handles longer timeouts. At an 800 MHz time base, timeouts
of one to 10 seconds use period 3 and report 10, and longer timeouts are
handled by the core, which pings every 5.4 seconds. The
booke_wdt_period parameter still selects the initial period, except that
periods shorter than the one second minimum timeout are rounded up to
it. Check its range, as larger values now overflow the conversion
(period 0 already did on e500, so its Kconfig range now starts at 1).

The 47x cores use the same code, but I could not find their TCR[WP]
definition, so the 47x periods are unverified.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/Kconfig     |  4 +--
 drivers/watchdog/booke_wdt.c | 56 ++++++++++++++++++++++++++++++++----
 2 files changed, 53 insertions(+), 7 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index f65b1e487373..f72a11b407d5 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2121,7 +2121,7 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
 	int "PowerPC Book-E Watchdog Timer Default Timeout"
 	depends on BOOKE_WDT
 	default 38 if PPC_E500
-	range 0 63 if PPC_E500
+	range 1 63 if PPC_E500
 	default 3 if !PPC_E500
 	range 0 3 if !PPC_E500
 	help
@@ -2129,7 +2129,7 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
 	  Book-E watchdog driver.  A watchdog "event" occurs when the bit
 	  position represented by this number transitions from zero to one.
 
-	  For Freescale Book-E processors, this is a number between 0 and 63.
+	  For Freescale Book-E processors, this is a number between 1 and 63.
 	  For other Book-E processors, this is a number between 0 and 3.
 
 	  The value can be overridden by the wdt_period command-line parameter.
diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 3565e7d55427..6f4de76406c9 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/smp.h>
 #include <linux/stringify.h>
@@ -96,21 +97,54 @@ static unsigned int sec_to_period(unsigned int secs)
 	return 0;
 }
 
+#define MIN_WDT_PERIOD		1
+#define MAX_WDT_PERIOD		63
 #define MAX_WDT_TIMEOUT		period_to_sec(1)
+#define MAX_HW_HEARTBEAT_MS	0
 
 #else /* CONFIG_PPC_E500 */
 
+/*
+ * TCR[WP] selects time base bit 2^(21 + 4 * WP), so the watchdog period is
+ * 2^21, 2^25, 2^29 or 2^33 time base clocks. The first watchdog event after
+ * a ping comes up to one period later and only sets TSR[ENW], the second one
+ * sets TSR[WIS] and raises the watchdog exception, and the third one resets
+ * the board. The exception thus comes one to two periods after the last
+ * ping, and the reset two to three periods.
+ *
+ * Use one period as the hardware timeout: a ping within it always comes
+ * before the second event, so neither the watchdog core nor userspace
+ * pinging in time raises the exception, and the board resets two to three
+ * timeouts after the last ping.
+ */
+#define MIN_WDT_PERIOD		0
+#define MAX_WDT_PERIOD		3
+
+static unsigned int period_to_ms(unsigned int period)
+{
+	return div_u64(1000ULL << (21 + 4 * period), ppc_tb_freq);
+}
+
 static unsigned long long period_to_sec(unsigned int period)
 {
-	return period;
+	return period_to_ms(period) / 1000;
 }
 
+/* Shortest period with a hardware timeout of at least secs */
 static unsigned int sec_to_period(unsigned int secs)
 {
-	return secs;
+	unsigned int period;
+
+	for (period = 0; period < MAX_WDT_PERIOD; period++)
+		if (period_to_ms(period) >= secs * 1000)
+			break;
+
+	return period;
 }
 
-#define MAX_WDT_TIMEOUT		3	/* from Kconfig */
+/* Longer timeouts are handled by the watchdog core */
+#define MAX_WDT_TIMEOUT		0
+#define MAX_HW_HEARTBEAT_MS	period_to_ms(MAX_WDT_PERIOD)
 
 #endif /* !CONFIG_PPC_E500 */
 
@@ -210,6 +244,10 @@ static int booke_wdt_stop(struct watchdog_device *wdog)
 static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 				 unsigned int timeout)
 {
+	/* Report the hardware timeout if the core does not handle it */
+	if (timeout * 1000 <= wdt_dev->max_hw_heartbeat_ms)
+		timeout = period_to_sec(sec_to_period(timeout));
+
 	wdt_dev->timeout = timeout;
 	booke_wdt_set(wdt_dev);
 
@@ -275,10 +313,18 @@ static int __init booke_wdt_init(void)
 			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
 	}
 
+	if (booke_wdt_period < MIN_WDT_PERIOD ||
+	    booke_wdt_period > MAX_WDT_PERIOD) {
+		pr_warn("invalid booke_wdt_period %d, using %d\n",
+			booke_wdt_period, CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT);
+		booke_wdt_period = CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
+	}
+
+	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
+	booke_wdt_dev.max_hw_heartbeat_ms = MAX_HW_HEARTBEAT_MS;
 	booke_wdt_set_timeout(&booke_wdt_dev,
-			      period_to_sec(booke_wdt_period));
+			      max(period_to_sec(booke_wdt_period), 1ULL));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
 	if (booke_wdt_enabled)
 		booke_wdt_start(&booke_wdt_dev);
 
-- 
2.56.1

