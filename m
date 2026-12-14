Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270875;
	b=46mrorijRN1cMhE6Te889uLRf8imDCPGubXwyHcGXJoXewUcPWJsGN7Y/wfy4tlKTBDd
	 fxQHRtUmJXgXzcFnHcGDWQA4T6nxrs/725QI0UHtqpSI2tHziG2BRlVrjU7N/VAothXUk
	 vdayBo10IT49iUQ1Oxko4E7ZqD8ZG+VoPYNwUD6ZdKLv1MW7Wtxb7h5IWUXwAgleyAe3g
	 47XdFZsM1BayPp1I8EbmHXPNfrfN53BwbXAPx0By4l4rfAi94LOmfweLlyu4XENBjzhPh
	 ZOU4oYNH9/39Fq7dN/CMf+8kfSALjZI/Nnm1pj4io2N+XE7oufEzqHwdQAw8NiRZsAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270875;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Egzd3umr2c02x3X5gSZVKKP8vsTrEusT742jn200kXE=;
	b=2Sun7UKHdXT8o01gVb0oTzFFfAPVhqqCFKeRb2yH0I11V9V+hboobfnVWuzQUPFwuTk7
	 J0dfyzRJ9ZzovY5PtfbpcJAGsEG9iEVGqgVopk1vZfzw2OpZAG13ygttJ5Lvc3ix8UdvD
	 Y/uo0UN5ed7NR0IVsYoDatDGg03wJc94QPMVpoU9WX/Q/3gx10W4naQw2u0GUsLLAfa+q
	 uzqPTkI9HnOh5W4XZeFgO4dhhos65o/P22+ljE90RRi3yeaWqlC6tZFwE4xNpUI2mejvg
	 lioC/YZexrO1bxKn1fH9faoDDLCamFcXwEU9sICRx1agINFzdYV5Na6fsYECLEjDDQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=empyreal.works;
	spf=pass smtp.mailfrom=empyreal.works;
	dkim=pass header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b="E1+FDX/R";
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B3F606A31D
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 17:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=empyreal.works
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=empyreal.works
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=E1+FDX/R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
	s=protonmail2; t=1797270856; x=1797530056;
	bh=Egzd3umr2c02x3X5gSZVKKP8vsTrEusT742jn200kXE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=E1+FDX/RLluqr2Sz6MW2MfJYLluyQXbKAuKIRUC33HaNo30jS+xCpzE/GCVdXo1FM
	 Zcgsgo1gy8tAxt9rWG48FuoT5wJiYZJjMJ3vbdcA8oLSMNUfRw8ndwQauPRx3wndyb
	 T2iTGWbTWwtayo/BUJmaysQnJ6dS751NFy1Y+EpCeNk5s/m84cgIqEZc6X9eUMBvYG
	 ulze3it6W2Q38FWhAQb5kZ1PCfIQtIS2htWyo3xtbXeGwmU2heHF0Bc1IpFSRp1ViH
	 RbGGA0dXytTR1WJ61YjA4R6hL6YcT7v0Gk0PTrErb1P8GpFm7aRJ98PmhVvyzTjAwg
	 X3/AyhvkhQ4Ig==
Date: Mon, 14 Dec 2026 17:54:11 +0000
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] watchdog: sp5100_tco: stop active timer across system sleep
Message-ID: <20261214-sp5100-tco-sleep-4e81b2c9@empyreal.works>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: 526173dfd48ca0d5ff842fa39e39185a8b89a4e5
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

sp5100_tco defines no system-sleep callbacks, so an armed hardware
watchdog keeps counting through suspend-to-idle with nothing to ping it
and resets the system once the sleep outlasts the heartbeat timeout. On
EFCH MMIO systems, platform firmware can also clear
EFCH_PM_DECODEEN_WDT_TMREN during sleep, leaving the timer disabled
after resume.

Add suspend and resume callbacks that stop an active timer before sleep
and, on resume, re-assert EFCH_PM_DECODEEN_WDT_TMREN and the MMIO timer
enable on EFCH MMIO layouts, restore the reset action bit and configured
timeout, and restart the timer if the watchdog was active.

Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>
---
 drivers/watchdog/sp5100_tco.c | 67 +++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/drivers/watchdog/sp5100_tco.c b/drivers/watchdog/sp5100_tco.c
index 88f38a3e4021..b6cf802caf57 100644
--- a/drivers/watchdog/sp5100_tco.c
+++ b/drivers/watchdog/sp5100_tco.c
@@ -619,6 +619,7 @@ static int sp5100_tco_probe(struct platform_device *pde=
v)
 =09watchdog_stop_on_reboot(wdd);
 =09watchdog_stop_on_unregister(wdd);
 =09watchdog_set_drvdata(wdd, tco);
+=09platform_set_drvdata(pdev, tco);
=20
 =09ret =3D sp5100_tco_setupdevice(dev, wdd);
 =09if (ret)
@@ -635,10 +636,76 @@ static int sp5100_tco_probe(struct platform_device *p=
dev)
 =09return 0;
 }
=20
+/*
+ * Nothing pings the watchdog while the system sleeps, so stop it across
+ * sleep. Platform firmware can clear EFCH_PM_DECODEEN_WDT_TMREN during a
+ * sleep transition, leaving the timer disabled on wake, so re-enable it o=
n
+ * EFCH MMIO systems before restoring the timeout and restarting the timer=
.
+ */
+static int sp5100_tco_suspend(struct device *dev)
+{
+=09struct sp5100_tco *tco =3D dev_get_drvdata(dev);
+
+=09if (watchdog_active(&tco->wdd))
+=09=09return tco_timer_stop(&tco->wdd);
+
+=09return 0;
+}
+
+static void sp5100_tco_reenable_mmio(struct device *dev)
+{
+=09void __iomem *addr;
+
+=09if (!request_mem_region_muxed(EFCH_PM_ACPI_MMIO_PM_ADDR,
+=09=09=09=09      EFCH_PM_ACPI_MMIO_PM_SIZE,
+=09=09=09=09      "sp5100_tco")) {
+=09=09dev_warn(dev, "Memory region 0x%08x busy, timer not re-enabled\n",
+=09=09=09 EFCH_PM_ACPI_MMIO_PM_ADDR);
+=09=09return;
+=09}
+
+=09addr =3D ioremap(EFCH_PM_ACPI_MMIO_PM_ADDR, EFCH_PM_ACPI_MMIO_PM_SIZE);
+=09if (addr) {
+=09=09efch_update_pm_reg8(addr, EFCH_PM_DECODEEN, 0xff,
+=09=09=09=09    EFCH_PM_DECODEEN_WDT_TMREN);
+=09=09tco_timer_enable_mmio(addr);
+=09=09iounmap(addr);
+=09}
+
+=09release_mem_region(EFCH_PM_ACPI_MMIO_PM_ADDR, EFCH_PM_ACPI_MMIO_PM_SIZE=
);
+}
+
+static int sp5100_tco_resume(struct device *dev)
+{
+=09struct sp5100_tco *tco =3D dev_get_drvdata(dev);
+=09u32 val;
+
+=09if (tco->tco_reg_layout =3D=3D efch_mmio)
+=09=09sp5100_tco_reenable_mmio(dev);
+
+=09val =3D readl(SP5100_WDT_CONTROL(tco->tcobase));
+=09if (action)
+=09=09val |=3D SP5100_WDT_ACTION_RESET;
+=09else
+=09=09val &=3D ~SP5100_WDT_ACTION_RESET;
+=09writel(val, SP5100_WDT_CONTROL(tco->tcobase));
+
+=09tco_timer_set_timeout(&tco->wdd, tco->wdd.timeout);
+
+=09if (watchdog_active(&tco->wdd))
+=09=09return tco_timer_start(&tco->wdd);
+
+=09return tco_timer_stop(&tco->wdd);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(sp5100_tco_pm_ops, sp5100_tco_suspend,
+=09=09=09=09sp5100_tco_resume);
+
 static struct platform_driver sp5100_tco_driver =3D {
 =09.probe=09=09=3D sp5100_tco_probe,
 =09.driver=09=09=3D {
 =09=09.name=09=3D TCO_DRIVER_NAME,
+=09=09.pm=09=3D pm_sleep_ptr(&sp5100_tco_pm_ops),
 =09},
 };
=20
--=20
2.56.0

