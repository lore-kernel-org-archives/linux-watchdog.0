Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883505;
	b=C1InRNrIlv0vM2iQo0Y2Qwu/WAnsNujwU3URVk4r33RMaEGFBRNbuGf7mwUQgiZp3oLl
	 XEbUo21cx9h5CgxXe6Ha8bqyOZ0lsCmrzUrGj+NSieiptPytVsLC2Bxj8nlQXxq5k2es5
	 WMq6uSCv1MlV8ATFrtPAtljfky7dXJR7v8Qm6ZY3nq8twKha0VL2zMT5jGZMQN98FdN4U
	 lB7b/g/UHu/AtrKh2BPEnXaDz5UhPJtPIBD2dLnjI62OsBZm3raGWBEie3MQCBWN79uhH
	 Ng+M/744vW2M7zPwZrr7RD5Je8rgCfzu+0KRcTY0c1IiWX7u0oVQ+HsQf9w1iddTBKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yz7Isl1lyl87t1A/CrrcV+WHtjRTlWUr+gXc0hjwKxg=;
	b=F/ptuXou8mtEk1Lq9TqxNbqjusUPix6wVp1yXf+fdv41cXBCYgLTY05xtaF72Nhh2y16
	 EuJcyKXav+V2z4KQ2Baw+S+qLd31NUCQHs8bJ62N1OCuk8Aw2yDbg66AnDZ3+VcBFSCXs
	 bNG5J/lNq30EkzWBHAcyKahvur15MFxBNdPhvb4VJxqmMgArSfHPLDBRNKTo/ERM7ufPn
	 evJq/RM6QNRXjgleJsE/4J3LehbXk8jbnGOC9UWH1Eh6za9UMkQrlgemsFqYSgPJIvi1F
	 O/gxx9Z6htSWyOAruaO3cMD2Q4sMGxNacXEKhiu+hv8VwRAvjuFDzNUYlUBT0gGyV4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOIfhs8L;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683F5606A31A
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 06:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOIfhs8L
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso912128a91.3
        for <linux-watchdog@vger.kernel.org>; Wed, 09 Dec 2026 22:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883505; x=1797488305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yz7Isl1lyl87t1A/CrrcV+WHtjRTlWUr+gXc0hjwKxg=;
        b=eOIfhs8LXLJgnu7mW7oPQJ5eLvoUlHQApwPQ+fC5CNXlKfipO4dm+DA4aEGm8gI/4q
         eXsET923WFJ8OG8rtPH9PQkBuNq0zeLMDd8Cpn5PnAkWakuHcYZyR/hP0rI+GgqOjrxx
         w5mEpUG7t8RfKhYvsiYWwgx7vDiW6oIggrrKI7jbGPVcfNdMjxTyIBnddMFM7MrLFVi8
         PTzmqAR6c3QLeNvibmDEdPWSsytf+3hifVb5NhBPEnOM2XVVX4VMyjwtmqoONjhL3cO7
         7Nn0hkTNEt+/LiFCWgiHcQUOGVnufC31oevzRe2b6y71RMmmuWec0jUiN32s8EdOr6+p
         eNag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883505; x=1797488305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yz7Isl1lyl87t1A/CrrcV+WHtjRTlWUr+gXc0hjwKxg=;
        b=tOb5WkThJv5aWpllMd9f42uqmZk//RYa3O2dt/tjB8uSQ1c17jLZ0lM+YL3mzhPD35
         FFLku3z+tuds9qWXSJSJZOaE8IbMXo0MyHmQ4xO50mWTspHY4Niaf4SduitDJ7hO1vDa
         GLTyQhqEkznekrCujsdfjuq3jULzAbpnQoYKz6VKzSl5CgFv3RFD4pJKP/gnIV0TcJ93
         A8Zf/eQ3SbbqDKfXo4EWcNvdowkjNW7t7tKtXLHGftFoN51tauKuBUVq50Ehx+cjWFDA
         gb5lTCulODJRa36EbXmmmlXevCJGL0rxIa218AG9DVDoi8iRFNAs8O07qKm8V3P7aicZ
         3XNQ==
X-Gm-Message-State: AB4q+uEMD2WslJTzwe7dnCsGt33vk1Raq/oMPeffl2P3aA/A9cnTzomZ
	5STK8b7fcvq4c72EHyvA2duVr1ne09/X9Kh5Qb5QTCuGnD82xo1SQN7EPs6hdA==
X-Gm-Gg: AZFdTZfUm5WU+jLaQr1ORp6aBzqHjyMqbk6v3huNyR0bBHs0ALqQARAAWejBg1RyztN
	DPfJPMHgjz5QRNgruZVSyrIROIfaDw2rGUf1oaWJX2c6wUHvlO7AsQdmQTCiGY2zJAoWYBXpupm
	sQbHFAck6AHDm0F+3i04U+whDLWjqs51BF8UF4YXMAxxzFgP5CzXq5Q1pPrHoDic7b8qaKeohFV
	DgklS7oFFj8oom3E3nFxGADdEBslIA+3yPI9f2JHilcnulWyhkw+Kcq6ClOMSAIARTKlmZeE2wd
	Dwo7ofh6BarS5rbn4sDs4JJWNSJyB/8/Mu1MFVJWRx1AalM8xn03gKrLts3wywyBMVRbjKhuW+v
	LHUvMwk3FxNzXjqCetsj2KNIURTwGZ87pKwgVw0QsuLCtAz28tPzLTBQp4IjKpilApim7QAQtLj
	VcAjrYAeheNG61M7Ye41CaN0CyheT6QrRXluT5hlr/5OkdkSAbiBrKJ6cCBvp3Pw1CCdWB1MzkG
	9CNNyyWLNKxmDBr3Hd8kQyKnKSIZeBeHKDxMsRRt4fZpAHzH2xWJoECgyY3Nuw6h+aRTe80+Bzu
	Zb3vHf7CW1KiPr+cz/hvxblmnz1hRkUffIRUV43XrYMBbKWtNpiuV5Q3pOABDCpJevx1J8tVESu
	ssZuetR/plRhoRFIja1Uc8fGjywscwWzkEyCt2eizLzrFZE/ONv7HEBEY4iL0v+UjDGGY7PZg1O
	rQyXvcHfLhLGchVhzKx02eEPc=
X-Received: by 2002:a17:90a:f94f:b0:3b0:9bfa:72b1 with SMTP id 98e67ed59e1d1-3b86f36147bmr5912779a91.49.1796883504670;
        Wed, 09 Dec 2026 22:18:24 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f7155sm1247124a91.0.2026.12.09.22.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:18:24 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v4 2/2] watchdog: ath79_wdt: convert to the watchdog core
Date: Wed,  9 Dec 2026 22:18:18 -0800
Message-ID: <20261210061818.306060-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210061818.306060-1-rosenp@gmail.com>
References: <20261210061818.306060-1-rosenp@gmail.com>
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
  action, mark it WDOG_HW_RUNNING so that the core keeps it alive until
  userspace takes over. The timer is not touched in probe: the core
  pings it on registration when handle_boot_enabled is set and leaves
  the bootloader's countdown alone otherwise.

Tested on a TP-Link Archer C7 v2 (QCA9558) running linux-next with the
driver as a module:
- ping then magic close stops it; close without magic resets the board
  after the 15 s timeout, and the next boot reports WDIOF_CARDRESET;
- a 150 s timeout, beyond the 107 s hardware limit, resets the board
  150 s after the last ping;
- a watchdog started from the bootloader with a 107 s timer is kept
  alive by the core past 107 s until userspace opens it; with
  watchdog.handle_boot_enabled=0 the board resets when the bootloader's
  107 s countdown expires, not 15 s after the driver loads;
- WDIOC_SETTIMEOUT to 30 s and no more pings resets the board 30 s after
  the last ping;
- rmmod and insmod work, and with nowayout=1 timeout=20 a magic close
  does not stop it and the board resets 20 s later.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/Kconfig     |   1 +
 drivers/watchdog/ath79_wdt.c | 270 +++++++++--------------------------
 2 files changed, 72 insertions(+), 199 deletions(-)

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
index 3c04fcd96beb..f614a809f1bf 100644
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
@@ -98,202 +94,80 @@ static inline void ath79_wdt_enable(void)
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
+	struct ath79_wdt *wdt = watchdog_get_drvdata(wdd);
 
-	return stream_open(inode, file);
-}
-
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
-{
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
-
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
-}
-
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
-	}
+	wdt->wdd.info = &ath79_wdt_info;
+	wdt->wdd.ops = &ath79_wdt_ops;
+	wdt->wdd.parent = dev;
+	wdt->wdd.min_timeout = 1;
+	wdt->wdd.max_hw_heartbeat_ms = div_u64(U32_MAX * 1000ULL, wdt->freq);
+	wdt->wdd.timeout = WDT_TIMEOUT;
 
-	ctrl = ath79_wdt_rr(WDOG_REG_CTRL);
-	boot_status = (ctrl & WDOG_CTRL_LAST_RESET) ? WDIOF_CARDRESET : 0;
+	watchdog_set_drvdata(&wdt->wdd, wdt);
+	watchdog_init_timeout(&wdt->wdd, timeout, dev);
+	watchdog_set_nowayout(&wdt->wdd, nowayout);
+	watchdog_stop_on_reboot(&wdt->wdd);
 
-	err = misc_register(&ath79_wdt_miscdev);
-	if (err) {
-		dev_err(&pdev->dev,
-			"unable to register misc device, err=%d\n", err);
-		return err;
-	}
+	ctrl = ath79_wdt_rr(wdt, WDOG_REG_CTRL);
+	if (ctrl & WDOG_CTRL_LAST_RESET)
+		wdt->wdd.bootstatus = WDIOF_CARDRESET;
 
-	return 0;
-}
-
-static void ath79_wdt_remove(struct platform_device *pdev)
-{
-	misc_deregister(&ath79_wdt_miscdev);
-}
+	if ((ctrl & WDOG_CTRL_ACTION_MASK) == WDOG_CTRL_ACTION_FCR)
+		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
 
-static void ath79_wdt_shutdown(struct platform_device *pdev)
-{
-	ath79_wdt_disable();
+	return devm_watchdog_register_device(dev, &wdt->wdd);
 }
 
 static const struct of_device_id ath79_wdt_match[] = {
@@ -304,8 +178,6 @@ MODULE_DEVICE_TABLE(of, ath79_wdt_match);
 
 static struct platform_driver ath79_wdt_driver = {
 	.probe		= ath79_wdt_probe,
-	.remove		= ath79_wdt_remove,
-	.shutdown	= ath79_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.of_match_table = ath79_wdt_match,
-- 
2.56.1

