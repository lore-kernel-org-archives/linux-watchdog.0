Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068942;
	b=WZpx6dURwMsoS/LcokcIzrg3ddKsqpPfC0eURmzQvNn0em7aNC0b7JWuhOW9F8DdjuHB
	 SuORkyL+b2e0R0JsOxSbgwisrGVennyjGaf1IkMZKnPx3U4J1vubryfsvwVaGnbKJ6ESK
	 zqd7nY+MMdunclAsD/FDkmXjODcwadBBnYMpbOJW3/HhZMlGDS+rI7pzlykewtbnp1Ods
	 TEclBo/EKLDYTHeTQIXHvMIXZMSCD8wwl0uk1hOLeOLZSbtukP/7sDR24dLCezUe/R2Ab
	 UoHvCieY4IrQpCr5/cr0FCytbzNWfUCUUOOX7ANCi+8lr5hm9E6ZmHMKymh1nATktGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3atovkeq8k8oNExYgo57QI0kBPCGexqqQQcTQ8Ha8H4=;
	b=I7/sdzXDsyN8+GCUk/yyrNk/Anv7yRd1Hx3MIv6r45eLUB0gDELKtlwEp3L8JanBPpgi
	 DTD3mL7leVNzDr0QB/NAXFLttE9pxntuYKC3LlL9cc5rSQvfean/8SSOxODb/k/tahg+Q
	 WPV7aQ4bHRI83EkA70HonX6Xxs6IDIDpsWGT1p8goTCrOHfOpSPp5JYGTmqMmWfqHpE4a
	 adrNcMZpi8gGt0Ib5fRkhzeL4UlatdUy3FLbj3SAZwaGoFbjcYduLZzImgCQnKVXZ9Zlv
	 DvbyayuugiXk7If4LJuj/j+wv0eXrgpqucAWslroTTLRteyb9YbN0rfptpfXrrbiANQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXDEqY0v;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E7F606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 09:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXDEqY0v
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so949154a91.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 01:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797068940; x=1797673740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3atovkeq8k8oNExYgo57QI0kBPCGexqqQQcTQ8Ha8H4=;
        b=kXDEqY0vjROzqQWYxri/+Ci/NIEb6Ewj9Sr934B9EG4fzqqD+QefOpevDucJK0mwuq
         IMxzoxpu5m1R0bsirOtn63k2kD6NYXb2X7/odGb1gwEx2noyonofyZDZiLZ2Dd8JEqKS
         485T6qwAbPSKVNHNEkeZK22gH0pVwzfOXsT2tGU33pXhwdu5sTCQt14iPdNYDI29gQTJ
         fBDrd69xG0DT2UpJyrpjLONn97QlQkRgnaJvTqoLPyGwkg63+BRnB2FNWGpfvQpC9pNl
         KuCsCDukpW3YFwDk7Yz+QsTuvbV/4ofghHjNt1h80vZaUTwUSqXKmxQUpsSLApb0zZ0o
         fJiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068940; x=1797673740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3atovkeq8k8oNExYgo57QI0kBPCGexqqQQcTQ8Ha8H4=;
        b=lw/QdHYWhjFX3EcgaCWWE7Ub2oguMMn7Yu05NO4ux2aiV+2xzCrYkt00Be/dVWb97W
         mypqDzGgjTUugn5PZxWtk4SOsXxCVbPGas258HyiaipupURwFOgzJytpXy+kv2mqSQPE
         tzx+25Ccza0fO7QUznwwwmhMCT06eBOUIrD9S0A2mx2rOx6DEgCMKE4PwvaPxZj8EtWb
         bjeeOObSFPk45QYiWWACIGzsyZnMvqwnyWYt92UJY6tSBHnYaa7S3vS5gI1MPuWIl8zf
         kFPDA9Uop1+7s/CQ7VBI85Aa0BGgrFvXGAUpfaCDTH69K8q/e+fN4jGsXD35ZI1qGy9P
         nJ6A==
X-Forwarded-Encrypted: i=1; AL+hErEQR4YpejxJQTF2NgeE/m4L3DBEFNJPVjzPMDW+5Fd7px/Z+nMqxIi5447tBFpaKmmL+3eE6/2eJD548YKPjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uElloyNvl7ZtWyvL8zzhH6xB8L5zDfQVw0wkFcbflMcpm1eXI59
	QHQYo8MzabP3t4lN6Ss3pgOlYgmd5pbNwhlXaoMT/0MUoZo5Lryfv6Zq
X-Gm-Gg: AZFdTZfT+Yfg/WEee/ACP1Pu0Kdp5NmlQcn+i6w6IsFuH0+pgxqz2WmCm4sVfsKyhh/
	i6bZGFBSfZkSf8swVMyLL6ucS5dTurejAJyTQ0CfIvrpaQgFZ5jA6IcFdJufJ67adC7JQc/HssV
	093vYlreS7BhloSAaBIYM75UppOQF1RDiiRRU8oM3ftrMOdMaKWSdJuOkI8ucLgJOGhza1gT3UC
	dX4sVhPvP0KwnrbuTsmBJ1QUVljY+QDhINqjQfg36hvdOP8Xw5A9AZcc6uEjCEymOMDpL49FQPy
	IzhgGGgTBng4LLeLCbKELh/wwhYQi0z7GmdcP7lNxdkKTOnlYsMGJQ49as2fbZEkaX7i4L2/Xya
	MqK4N1JLrnNLH6k+vjbK9Uxu2gnBu0FBtKzKkoFTe5LG/j/zl4ws5D1FmTOgDB7iJrDusAx1NLr
	NROfWGYCmWGCqTPGPxAW2n0TZ2jt1Jpqr6J84CQSlcGncn+mhr9/Nt0pMm1q5qqsj/h4Am6jngQ
	AF7Z9+VU/+vsRfY/QvNUDZikdPRgH35ULgsFEHT7mUgpsFD2w/qNndpZdwXG2mnngbL1qugMCou
	TXyVC8zQ9rMRMB8xIIluL/VvUwcIPAiX7BjWHze6oNmZgVqp+z5X0/clpgRDS8rJlzRA+iskmFo
	9IW9UbFR59nsCfdicGJzBPHtXrMogVLaCbmhxqeiNXg1ntPUQbmoVa/PFFJ1KWvRzNk6imWO1JF
	NpfoIhlkd8+WEs02pHrObYl7DeHa/BJXdBonInWFJcqfxuiXfSgMAdSg995Itc
X-Received: by 2002:a17:90b:3c91:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b8ea036353mr256793a91.56.1797068940419;
        Sat, 12 Dec 2026 01:49:00 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm7636075a91.16.2026.12.12.01.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:48:59 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/6] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Sat, 12 Dec 2026 01:48:40 -0800
Message-ID: <20261212094845.605218-2-rosenp@gmail.com>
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

TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
the watchdog by setting its period to 0. On e500 that selects the most
significant time base bit, which practically never toggles. On 4xx, WP 0
is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
APM82181. Stopping the watchdog therefore resets the board right away.

On a Meraki MX60 (APM82181), a magic close from userspace

  ubus call system watchdog '{"magicclose": true, "stop": true}'

resets the board at once, and TSR[WRS] reports a chip reset forced by the
watchdog after the reboot.

The driver builds for e500 and 44x/47x only (BOOKE_WDT depends on
BOOKE || 4xx, that is PPC_E500 || 44x), and already uses CONFIG_PPC_E500
to choose the TCR[WP] layout. Whether the watchdog can be stopped is a
property of that layout: only e500 has a period that practically never
expires. Say so in a WDT_CAN_STOP definition next to the layout.

When the watchdog cannot be stopped, leave it running and set
WDOG_HW_RUNNING, so the watchdog core keeps pinging it. Ping it before
that, as the core's first ping comes half a heartbeat after the stop,
however long ago the last ping was.

Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1224d1737e87..993e811ff9d2 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -28,12 +28,21 @@
  */
 
 
+/*
+ * The driver builds for e500 and for 44x/47x only. TCR[WRC] cannot be
+ * cleared once it is set, so the watchdog can only be stopped by setting a
+ * period that practically never expires. e500 has one: period 0 selects the
+ * most significant time base bit. On 44x/47x period 0 is the shortest
+ * period, 2^21 time base clocks, and the longest is 2^33.
+ */
 #ifdef	CONFIG_PPC_E500
 #define WDTP(x)		((((x)&0x3)<<30)|(((x)&0x3c)<<15))
 #define WDTP_MASK	(WDTP(0x3f))
+#define WDT_CAN_STOP	true
 #else
 #define WDTP(x)		(TCR_WP(x))
 #define WDTP_MASK	(TCR_WP_MASK)
+#define WDT_CAN_STOP	false
 #endif
 
 static bool booke_wdt_enabled;
@@ -154,8 +163,8 @@ static void __booke_wdt_enable(void *data)
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * Only used when WDT_CAN_STOP: setting period 0 effectively disables the
+ * watchdog, as TCR[WRC] cannot be cleared.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -180,6 +189,18 @@ static int booke_wdt_start(struct watchdog_device *wdog)
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
+	/*
+	 * Without a period that practically never expires, the disable
+	 * sequence would reset the board: keep the watchdog running and let
+	 * the watchdog core ping it. Ping it now, as the core's first ping
+	 * only comes half a heartbeat later.
+	 */
+	if (!WDT_CAN_STOP) {
+		booke_wdt_ping(wdog);
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
 	on_each_cpu(__booke_wdt_disable, NULL, 0);
 	pr_debug("watchdog disabled\n");
 

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

