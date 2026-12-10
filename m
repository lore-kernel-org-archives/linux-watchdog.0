Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873222;
	b=5dmCXOjeHuoe+8yiSPjsZeRouPUVqKJTQOBY84mozhfx2rIHoG9wriRUKs23Y8S98otD
	 2SLbQ7GAB7iM+K5uXt0bK5bCY/kmRMM+xf2BumP+rmWF6lhLaJ7BSA6IqxsiClyqxjzXK
	 HJGPE9isFl0Mk1zRqIWKSgpW+8jw8JLk3rX/qB3NeXoD5+8pFytx8wd5uWmCUSVX2+tdL
	 5e5Py3BgA8aKF0TA8wR9vD3jtoBsRcwSxfgVMKSvc2KRr9GiodPRAbJ6fSwkTjOjLQnTK
	 ubiSycdzXEKv+8NxSdlgQhSEHimnYR1CxRZz0RaxOEp2dJDr47aQ1eXJcEErchRnIRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oyqLLWYljeMFNaYpX4g+YiVWgU74ZGxbI1MT2mwp2qo=;
	b=GZgPKjXi8HhskH3E1sTjhXJOuGfoMKb7PD43Za1XRCWcVnbzI4GS6XGxMRLnd3rtM+Lz
	 2/D6G2iLn/fjoOYKQUZS5ossz9t7sEIC6khxPRvsxDTccHakPjUwQzOvBN/2i+bfMel/1
	 c8M0HNd57t299aAVKs7ySQUtqVxT9YVI4O/wSNlG0PqrygazOf1snDwa/zLpowj9Vj94K
	 FpLcJwQvaieomQuurpSnXz0vS7esjUdCCK+guyvH+1jTxii/6+nuv7D8r+k0Iyguwbb+X
	 ZWUDIqyuboM3u4Zd+izkKBUMJlY5UbQzkRjZyaulyBQrb5XQfPxyBsAm6Irn7lkQ7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqTaYfJn;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA68B606A325
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 03:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA68B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqTaYfJn
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso800687a91.1
        for <linux-watchdog@vger.kernel.org>; Wed, 09 Dec 2026 19:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873221; x=1797478021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oyqLLWYljeMFNaYpX4g+YiVWgU74ZGxbI1MT2mwp2qo=;
        b=vqTaYfJnsOgz1vPllhIHHd8sDRc7D9Z/veVTd+Bm8SIqIz2w075ZiPb7o7moboa3Kw
         rqsH9gWYe8sLBu8j7FdEgY1NWtno3CJLWTRdzXs3s3GSUTZu5FKDjAvDlxYOjVwQ8VrJ
         r2Qg9VmKig+7kMzOS1PsJx6hXBvdYIQMCyr9Ui/ig9SP5FKnD+U7Wb7+9CELm/c3z56n
         TfnS+xI4dEFNbicspqoOb7gPYRvLBjTCkogHM27Nv+yYmklDiJm+zWEKlrZ3kBS7isyW
         1zQYnDv00YfbR1RWeC3JZzNoiEyzRP+YEPZ92LaJmfVe1NsZY/xGbicDNHAQo8a0MIHL
         a5wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873221; x=1797478021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oyqLLWYljeMFNaYpX4g+YiVWgU74ZGxbI1MT2mwp2qo=;
        b=HbpshBpZJ6AShNSiI4Nt3zB9hJkGdSyE3lHFA61vqZSbyKqo78IqbGLsV+MXfOe/je
         zDfIoXDJN7f8wmdJFdW0brexh3II9SsVrY73PKsaXPV37Y0RG1hrg+FsOYjCHfQkpoJb
         Cvw8CSklDFX6Vs2t9D9WUvIY1rGUnZKXbESxrMtypT2v9pa0dTZ7CIqvV3kev82Sf1Ly
         me6/F2HEi9PPCc3eJCkF+n3LUB65F+n2FKmvkuMLNgOBbOXSEb5W6h0BPsC1JGaHvicQ
         aPMzWjo+1NeHtqF8iqmooe93Qy7M1yz3WN0hYs20DLzUKjkSbc7KRx9rQddmWzGdWQSE
         QIfA==
X-Gm-Message-State: AB4q+uGTpz/wpu9vuo/Y/WejEsIKsQJep+AWa+bRkl0n7xGGDqyB36uL
	Zj8u74EKH0N6azstosfWRttmziDM2cJa+oDrMH3j8HULB5zEVbAqxX+U
X-Gm-Gg: AZFdTZcysVQBCwBKhljGXSenA8YPk59MY598rel5drAeLe+rFW4U53h0Nqeftrj/h88
	2K5xdFpDgMn21oDNj/ImhsCiCvEgzp1c1oD8jhyIobgXxrzeiqeeWX7hLg5EgmLVGDOZaQIaqXl
	Vb6HMlwPqxjxLSJBeplyjVj9tNEPvS23Fn1wyGIuvXIBSlDtn6fYM/YvTqY/zCBJTfLftWala0u
	77CQcWHQReDL3a3YDoralIUi5VGPD1fJyXyvlkYasWGF67mv8fubC8xviLv2rulElbcxgusIMYl
	2ruRZ57u+YK9PGp0xPt7POmxgBYJ3b2Gfl799KDpN1ucPOSKsHuuQ4oYZ3/14KpZKJei11is63G
	JeaPrn7zdH29+Ur4KLCwuB2/ob2hbs/c9EH2MFbMoP+NvsuEjLsgoh5n+xKBT3fGOYfslLLSdK9
	WEN5E+pWkDDsfBxNY2YPceLxXf2S17hqNyhYoJmaMDZuqKzl7vPBBQ7ly4EP/0WM4pM5W5IB4k/
	HdBYPEN0Nfddrkl9EktEIbnbkP8YPPkIGqyMy/Z4DIGX3HgZ5ZFW0JqRt1n5tBT+cEkuo4cMBwq
	nwFnfgVdt+/K9SsEaG92l+N24T7jBMW0neNVlZtkjF7hkIwLRHKKw2CnDIYZGzSzcmGelS5EF26
	oO5g4rdnHa5yXxk5yfKvXpb1Fu99s8CsdqEt7KzZ3BqWUbAmc45MyRzKYjQjvw2JAQtRT3Rtqsf
	POdA==
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr5218134a91.66.1796873220883;
        Wed, 09 Dec 2026 19:27:00 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f1e39sm771360a91.0.2026.12.09.19.26.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:27:00 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v3 2/2] watchdog: ath79_wdt: convert to the watchdog core
Date: Wed,  9 Dec 2026 19:26:53 -0800
Message-ID: <20261210032653.175241-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210032653.175241-1-rosenp@gmail.com>
References: <20261210032653.175241-1-rosenp@gmail.com>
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

The driver open-codes the /dev/watchdog interface with a miscdevice and
keeps its state in globals. Convert it to the watchdog core:

- keep the registers, clock rate and watchdog_device in a per-device
  struct instead of globals. This also fixes a bug: after a failed probe
  or an unbind, the global register pointer was left set, so every later
  probe, such as a retry after -EPROBE_DEFER from the clock, failed
  with -EBUSY;
- let the core handle open/release, magic close, nowayout and the
  ioctls;
- report the hardware limit as max_hw_heartbeat_ms rather than capping
  the timeout to it, so that longer timeouts are handled by the core's
  pinging. The TIMER register counts down at the watchdog clock rate,
  so it covers only U32_MAX / rate seconds: about 107 s from the 40 MHz
  reference clock on QCA955x, about 21 s from a 200 MHz AHB clock on
  AR913x;
- take the timeout from the "timeout-sec" DT property or the module
  parameter through watchdog_init_timeout(), falling back to 15 s as
  before;
- replace the .shutdown hook with watchdog_stop_on_reboot();
- if the bootloader left the watchdog running with the full chip reset
  action, reload it and mark it WDOG_HW_RUNNING so that the core keeps
  it alive until userspace takes over.

Tested on a TP-Link Archer C7 v2 (QCA9558) running linux-next with the
driver as a module:
- ping then magic close stops it; close without magic resets the board
  after the 15 s timeout, and the next boot reports WDIOF_CARDRESET;
- a 150 s timeout, beyond the 107 s hardware limit, resets the board
  150 s after the last ping;
- a watchdog started from the bootloader with a 107 s timer is kept
  alive by the core past 107 s until userspace opens it;
- rmmod and insmod work, and with nowayout=1 timeout=20 a magic close
  does not stop it and the board resets 20 s later.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/Kconfig     |   1 +
 drivers/watchdog/ath79_wdt.c | 278 ++++++++++-------------------------
 2 files changed, 82 insertions(+), 197 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index 637d08a5058f..decf038f1f5b 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -1853,6 +1853,7 @@ config ATH79_WDT
 	tristate "Atheros AR71XX/AR724X/AR913X hardware watchdog"
 	depends on ATH79 || COMPILE_TEST
 	depends on OF
+	select WATCHDOG_CORE
 	help
 	  Hardware driver for the built-in watchdog timer on the Atheros
 	  AR71XX/AR724X/AR913X SoCs.
diff --git a/drivers/watchdog/ath79_wdt.c b/drivers/watchdog/ath79_wdt.c
index 3c04fcd96beb..4c73d32bf3b3 100644
--- a/drivers/watchdog/ath79_wdt.c
+++ b/drivers/watchdog/ath79_wdt.c
@@ -13,26 +13,19 @@
  *	Copyright (C) 2000 Oleg Drokin <green@crimea.edu>
  */
 
-#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
-
 #include <linux/bitops.h>
+#include <linux/clk.h>
 #include <linux/delay.h>
-#include <linux/errno.h>
-#include <linux/fs.h>
+#include <linux/err.h>
 #include <linux/io.h>
-#include <linux/kernel.h>
-#include <linux/miscdevice.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
-#include <linux/platform_device.h>
-#include <linux/types.h>
-#include <linux/watchdog.h>
-#include <linux/clk.h>
-#include <linux/err.h>
 #include <linux/of.h>
-#include <linux/of_platform.h>
-#include <linux/uaccess.h>
+#include <linux/platform_device.h>
 #include <linux/stringify.h>
+#include <linux/watchdog.h>
 
 #define DRIVER_NAME	"ath79-wdt"
 
@@ -53,42 +46,45 @@ module_param(nowayout, bool, 0);
 MODULE_PARM_DESC(nowayout, "Watchdog cannot be stopped once started "
 			   "(default=" __stringify(WATCHDOG_NOWAYOUT) ")");
 
-static int timeout = WDT_TIMEOUT;
-module_param(timeout, int, 0);
+static unsigned int timeout;
+module_param(timeout, uint, 0);
 MODULE_PARM_DESC(timeout, "Watchdog timeout in seconds "
 			  "(default=" __stringify(WDT_TIMEOUT) "s)");
 
-static unsigned long wdt_flags;
-
-#define WDT_FLAGS_BUSY		0
-#define WDT_FLAGS_EXPECT_CLOSE	1
-
-static struct clk *wdt_clk;
-static unsigned long wdt_freq;
-static int boot_status;
-static int max_timeout;
-static void __iomem *wdt_base;
+struct ath79_wdt {
+	struct watchdog_device wdd;
+	void __iomem *base;
+	unsigned long freq;
+};
 
-static inline void ath79_wdt_wr(unsigned reg, u32 val)
+static inline void ath79_wdt_wr(struct ath79_wdt *wdt, unsigned int reg,
+				u32 val)
 {
-	iowrite32(val, wdt_base + reg);
+	iowrite32(val, wdt->base + reg);
 }
 
-static inline u32 ath79_wdt_rr(unsigned reg)
+static inline u32 ath79_wdt_rr(struct ath79_wdt *wdt, unsigned int reg)
 {
-	return ioread32(wdt_base + reg);
+	return ioread32(wdt->base + reg);
 }
 
-static inline void ath79_wdt_keepalive(void)
+static int ath79_wdt_ping(struct watchdog_device *wdd)
 {
-	ath79_wdt_wr(WDOG_REG_TIMER, wdt_freq * timeout);
+	struct ath79_wdt *wdt = watchdog_get_drvdata(wdd);
+	unsigned int ms = min(wdd->timeout * 1000, wdd->max_hw_heartbeat_ms);
+
+	ath79_wdt_wr(wdt, WDOG_REG_TIMER, div_u64((u64)wdt->freq * ms, 1000));
 	/* flush write */
-	ath79_wdt_rr(WDOG_REG_TIMER);
+	ath79_wdt_rr(wdt, WDOG_REG_TIMER);
+
+	return 0;
 }
 
-static inline void ath79_wdt_enable(void)
+static int ath79_wdt_start(struct watchdog_device *wdd)
 {
-	ath79_wdt_keepalive();
+	struct ath79_wdt *wdt = watchdog_get_drvdata(wdd);
+
+	ath79_wdt_ping(wdd);
 
 	/*
 	 * Updating the TIMER register requires a few microseconds
@@ -98,202 +94,92 @@ static inline void ath79_wdt_enable(void)
 	 */
 	udelay(2);
 
-	ath79_wdt_wr(WDOG_REG_CTRL, WDOG_CTRL_ACTION_FCR);
+	ath79_wdt_wr(wdt, WDOG_REG_CTRL, WDOG_CTRL_ACTION_FCR);
 	/* flush write */
-	ath79_wdt_rr(WDOG_REG_CTRL);
-}
-
-static inline void ath79_wdt_disable(void)
-{
-	ath79_wdt_wr(WDOG_REG_CTRL, WDOG_CTRL_ACTION_NONE);
-	/* flush write */
-	ath79_wdt_rr(WDOG_REG_CTRL);
-}
-
-static int ath79_wdt_set_timeout(int val)
-{
-	if (val < 1 || val > max_timeout)
-		return -EINVAL;
-
-	timeout = val;
-	ath79_wdt_keepalive();
+	ath79_wdt_rr(wdt, WDOG_REG_CTRL);
 
 	return 0;
 }
 
-static int ath79_wdt_open(struct inode *inode, struct file *file)
+static int ath79_wdt_stop(struct watchdog_device *wdd)
 {
-	if (test_and_set_bit(WDT_FLAGS_BUSY, &wdt_flags))
-		return -EBUSY;
-
-	clear_bit(WDT_FLAGS_EXPECT_CLOSE, &wdt_flags);
-	ath79_wdt_enable();
-
-	return stream_open(inode, file);
-}
+	struct ath79_wdt *wdt = watchdog_get_drvdata(wdd);
 
-static int ath79_wdt_release(struct inode *inode, struct file *file)
-{
-	if (test_bit(WDT_FLAGS_EXPECT_CLOSE, &wdt_flags))
-		ath79_wdt_disable();
-	else {
-		pr_crit("device closed unexpectedly, watchdog timer will not stop!\n");
-		ath79_wdt_keepalive();
-	}
-
-	clear_bit(WDT_FLAGS_BUSY, &wdt_flags);
-	clear_bit(WDT_FLAGS_EXPECT_CLOSE, &wdt_flags);
+	ath79_wdt_wr(wdt, WDOG_REG_CTRL, WDOG_CTRL_ACTION_NONE);
+	/* flush write */
+	ath79_wdt_rr(wdt, WDOG_REG_CTRL);
 
 	return 0;
 }
 
-static ssize_t ath79_wdt_write(struct file *file, const char *data,
-				size_t len, loff_t *ppos)
+static int ath79_wdt_set_timeout(struct watchdog_device *wdd,
+				 unsigned int new_timeout)
 {
-	if (len) {
-		if (!nowayout) {
-			size_t i;
-
-			clear_bit(WDT_FLAGS_EXPECT_CLOSE, &wdt_flags);
-
-			for (i = 0; i != len; i++) {
-				char c;
-
-				if (get_user(c, data + i))
-					return -EFAULT;
+	wdd->timeout = new_timeout;
 
-				if (c == 'V')
-					set_bit(WDT_FLAGS_EXPECT_CLOSE,
-						&wdt_flags);
-			}
-		}
-
-		ath79_wdt_keepalive();
-	}
-
-	return len;
+	return ath79_wdt_ping(wdd);
 }
 
 static const struct watchdog_info ath79_wdt_info = {
 	.options		= WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING |
 				  WDIOF_MAGICCLOSE | WDIOF_CARDRESET,
-	.firmware_version	= 0,
 	.identity		= "ATH79 watchdog",
 };
 
-static long ath79_wdt_ioctl(struct file *file, unsigned int cmd,
-			    unsigned long arg)
-{
-	void __user *argp = (void __user *)arg;
-	int __user *p = argp;
-	int err;
-	int t;
-
-	switch (cmd) {
-	case WDIOC_GETSUPPORT:
-		err = copy_to_user(argp, &ath79_wdt_info,
-				   sizeof(ath79_wdt_info)) ? -EFAULT : 0;
-		break;
-
-	case WDIOC_GETSTATUS:
-		err = put_user(0, p);
-		break;
-
-	case WDIOC_GETBOOTSTATUS:
-		err = put_user(boot_status, p);
-		break;
-
-	case WDIOC_KEEPALIVE:
-		ath79_wdt_keepalive();
-		err = 0;
-		break;
-
-	case WDIOC_SETTIMEOUT:
-		err = get_user(t, p);
-		if (err)
-			break;
-
-		err = ath79_wdt_set_timeout(t);
-		if (err)
-			break;
-		fallthrough;
-
-	case WDIOC_GETTIMEOUT:
-		err = put_user(timeout, p);
-		break;
-
-	default:
-		err = -ENOTTY;
-		break;
-	}
-
-	return err;
-}
-
-static const struct file_operations ath79_wdt_fops = {
+static const struct watchdog_ops ath79_wdt_ops = {
 	.owner		= THIS_MODULE,
-	.write		= ath79_wdt_write,
-	.unlocked_ioctl	= ath79_wdt_ioctl,
-	.compat_ioctl	= compat_ptr_ioctl,
-	.open		= ath79_wdt_open,
-	.release	= ath79_wdt_release,
-};
-
-static struct miscdevice ath79_wdt_miscdev = {
-	.minor = WATCHDOG_MINOR,
-	.name = "watchdog",
-	.fops = &ath79_wdt_fops,
+	.start		= ath79_wdt_start,
+	.stop		= ath79_wdt_stop,
+	.ping		= ath79_wdt_ping,
+	.set_timeout	= ath79_wdt_set_timeout,
 };
 
 static int ath79_wdt_probe(struct platform_device *pdev)
 {
+	struct device *dev = &pdev->dev;
+	struct ath79_wdt *wdt;
+	struct clk *clk;
 	u32 ctrl;
-	int err;
 
-	if (wdt_base)
-		return -EBUSY;
+	wdt = devm_kzalloc_obj(dev, *wdt);
+	if (!wdt)
+		return -ENOMEM;
 
-	wdt_base = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(wdt_base))
-		return PTR_ERR(wdt_base);
+	wdt->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(wdt->base))
+		return PTR_ERR(wdt->base);
 
-	wdt_clk = devm_clk_get_enabled(&pdev->dev, "wdt");
-	if (IS_ERR(wdt_clk))
-		return PTR_ERR(wdt_clk);
+	clk = devm_clk_get_enabled(dev, "wdt");
+	if (IS_ERR(clk))
+		return PTR_ERR(clk);
 
-	wdt_freq = clk_get_rate(wdt_clk);
-	if (!wdt_freq)
+	wdt->freq = clk_get_rate(clk);
+	if (!wdt->freq)
 		return -EINVAL;
 
-	max_timeout = (0xfffffffful / wdt_freq);
-	if (timeout < 1 || timeout > max_timeout) {
-		timeout = max_timeout;
-		dev_info(&pdev->dev,
-			"timeout value must be 0 < timeout < %d, using %d\n",
-			max_timeout, timeout);
+	wdt->wdd.info = &ath79_wdt_info;
+	wdt->wdd.ops = &ath79_wdt_ops;
+	wdt->wdd.parent = dev;
+	wdt->wdd.min_timeout = 1;
+	wdt->wdd.max_hw_heartbeat_ms = div_u64(U32_MAX * 1000ULL, wdt->freq);
+	wdt->wdd.timeout = WDT_TIMEOUT;
+
+	watchdog_set_drvdata(&wdt->wdd, wdt);
+	watchdog_init_timeout(&wdt->wdd, timeout, dev);
+	watchdog_set_nowayout(&wdt->wdd, nowayout);
+	watchdog_stop_on_reboot(&wdt->wdd);
+
+	ctrl = ath79_wdt_rr(wdt, WDOG_REG_CTRL);
+	if (ctrl & WDOG_CTRL_LAST_RESET)
+		wdt->wdd.bootstatus = WDIOF_CARDRESET;
+
+	if ((ctrl & WDOG_CTRL_ACTION_MASK) == WDOG_CTRL_ACTION_FCR) {
+		/* reload the timer with our timeout and let the core ping it */
+		ath79_wdt_ping(&wdt->wdd);
+		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
 	}
 
-	ctrl = ath79_wdt_rr(WDOG_REG_CTRL);
-	boot_status = (ctrl & WDOG_CTRL_LAST_RESET) ? WDIOF_CARDRESET : 0;
-
-	err = misc_register(&ath79_wdt_miscdev);
-	if (err) {
-		dev_err(&pdev->dev,
-			"unable to register misc device, err=%d\n", err);
-		return err;
-	}
-
-	return 0;
-}
-
-static void ath79_wdt_remove(struct platform_device *pdev)
-{
-	misc_deregister(&ath79_wdt_miscdev);
-}
-
-static void ath79_wdt_shutdown(struct platform_device *pdev)
-{
-	ath79_wdt_disable();
+	return devm_watchdog_register_device(dev, &wdt->wdd);
 }
 
 static const struct of_device_id ath79_wdt_match[] = {
@@ -304,8 +190,6 @@ MODULE_DEVICE_TABLE(of, ath79_wdt_match);
 
 static struct platform_driver ath79_wdt_driver = {
 	.probe		= ath79_wdt_probe,
-	.remove		= ath79_wdt_remove,
-	.shutdown	= ath79_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.of_match_table = ath79_wdt_match,
-- 
2.56.1

