Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278572;
	b=KPnbg83bbD9h+/CN+nT/Fwr7reTZb9U5sVnB7YXqivdayrmHmW0OZZKIbxBVOBFSpGYT
	 47nTyfgvHDQ2hUgxhHjmi7efVPfweWKjJXg/Gd9KFZ7AdnWIdhQqJ3lmGawKxI9k9NHoj
	 DPbZQZuCIXDXQWsNOAXxC5R6QnUPZ3/StvAELWGXwhf1une5Ka8knzaRCzQpQy3L0yA2M
	 x4ypKILuYV+YBa36GkeDWgt9qchKRefpZePb2rV4SY9NLv85Hg+VBMZwH6rGtgBFJrNKz
	 qmvSTX+cjVuCbr7yaJhQOPmkvNIKFzv0grerF3ad4Ms+UfC/78sYSMseNPASArBjLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278572;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+pSx5D4PW7+tWRKEqsO42J9CqSyws7lac4LKHqxu7o4=;
	b=R7wxa3mFHRQoGtSG/gH7Cv1YVtLH5c0mG78JOlZirJuq7/Knpx3flXP4i4e5jP9UrpNE
	 Jlzfy1N6dqCw9EIuPdwNBNY9K6ZYGcQiv1p1eaThx1akhYt94MNwLlYfksjJ4duJu2zLL
	 PP0ixb97pT8tE7pDDn5MDoRDx26GGfMVU5EwhhOtNlX1kWQuaJMqdSmFj4VBbqeQPjtLm
	 ZmVRPSOBF6uFwDsqbK6TYqFOYi0PJvCd5dWs4aeBfMcEkzeS9rw3OBEvi0wcC6UQ99Wcy
	 JFIZPZSywp+cZq5wst92l/xWUcttPBWSMCsYZk/rB9diAKSjP1Im6Fm2lXZjGgCBOkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=empyreal.works;
	spf=pass smtp.mailfrom=empyreal.works;
	dkim=pass header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=fWExFVA+;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BB3606A31D
	for <linux-watchdog@vger.kernel.org>; Mon, 14 Dec 2026 20:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=empyreal.works
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=empyreal.works
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=fWExFVA+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
	s=protonmail2; t=1797278568; x=1797537768;
	bh=+pSx5D4PW7+tWRKEqsO42J9CqSyws7lac4LKHqxu7o4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fWExFVA+rlWBW/B5BQHDDvaMPt72z+T8NRFq3nA99P2vejVr//umj0HsvN0e7BY5u
	 Huk4UoGTkvknzxdUycLD64VMjZ4cqow5/3L1T9S8ndXt1PACsi3eU75yZlMVJZwChH
	 5Dpph/GorsFHofyyILq+lk4JFNkq75zvW3byfFqUUvvPl2nKxDKiate5z/HiDWJ0rV
	 EAAJdtaDee1NLWQkyzbwziwqM4jEtnj4aIwM5I5llPOJrqZRUzoMNtpexr2k0HV4xR
	 xtIqZZpUscmxfRatXOTovfQztmhWObhNBc0RQQxfOvhMTAK68UBkhm/jQk+Lqz8Xnt
	 R55IqTIW1CyLw==
Date: Mon, 14 Dec 2026 20:02:41 +0000
To: Guenter Roeck <linux@roeck-us.net>, Wim Van Sebroeck <wim@linux-watchdog.org>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] watchdog: sp5100_tco: stop active timer across system sleep
Message-ID: <20261214-sp5100-tco-sleep-v2-8f1d4a70@empyreal.works>
In-Reply-To: <226c0702-6239-4974-aeb0-24ad1bed460d@roeck-us.net>
References: <20261214-sp5100-tco-sleep-4e81b2c9@empyreal.works> <sashiko-outbox-269223@kernel.org> <226c0702-6239-4974-aeb0-24ad1bed460d@roeck-us.net>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: 6a105b163653a95f64be723bf9830b83306bdd37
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
and resets the system once the sleep outlasts the heartbeat timeout.
Platform firmware can also clear the watchdog PM decode and resolution
bits during system sleep, leaving the timer disabled or misconfigured
after resume.

Add suspend and resume callbacks that stop an active timer before sleep
and, on resume, re-enable the watchdog PM registers across both EFCH
MMIO and legacy I/O-port layouts (sp5100, sb800, and efch), verify that
the hardware is enabled, restore the reset action bit and configured
timeout, and restart the timer if the watchdog was active.

Signed-off-by: Andrei Rusu de Castro <arc@empyreal.works>
---
v2:
  - Re-enable PM watchdog registers on resume for the sp5100, sb800, and
    efch I/O-port layouts in addition to efch_mmio (Guenter Roeck / Sashiko=
).
  - Propagate region-reservation, ioremap(), EFCH_PM_DECODEEN_WDT_TMREN
    readback, and SP5100_WDT_DISABLED errors from sp5100_tco_resume()
    instead of ignoring them.
 drivers/watchdog/sp5100_tco.c | 133 ++++++++++++++++++++++++++++++++++
 1 file changed, 133 insertions(+)

diff --git a/drivers/watchdog/sp5100_tco.c b/drivers/watchdog/sp5100_tco.c
index 88f38a3e4021..abdbeba93c7a 100644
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
@@ -635,10 +636,142 @@ static int sp5100_tco_probe(struct platform_device *=
pdev)
 =09return 0;
 }
=20
+/*
+ * Nothing pings the watchdog while the system sleeps, so stop an active
+ * timer across sleep. Platform firmware can reset the watchdog PM decode =
and
+ * resolution bits across sleep, leaving the timer disabled or at a differ=
ent
+ * resolution on wake, so re-enable the layout's PM registers before resto=
ring
+ * the action bit, timeout, and running state.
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
+static int sp5100_tco_reenable_mmio(struct device *dev)
+{
+=09void __iomem *addr;
+=09int ret =3D 0;
+=09u8 val;
+
+=09if (!request_mem_region_muxed(EFCH_PM_ACPI_MMIO_PM_ADDR,
+=09=09=09=09      EFCH_PM_ACPI_MMIO_PM_SIZE,
+=09=09=09=09      "sp5100_tco")) {
+=09=09dev_err(dev, "Memory region 0x%08x already in use\n",
+=09=09=09EFCH_PM_ACPI_MMIO_PM_ADDR);
+=09=09return -EBUSY;
+=09}
+
+=09addr =3D ioremap(EFCH_PM_ACPI_MMIO_PM_ADDR, EFCH_PM_ACPI_MMIO_PM_SIZE);
+=09if (!addr) {
+=09=09dev_err(dev, "Address mapping failed\n");
+=09=09ret =3D -ENOMEM;
+=09=09goto out;
+=09}
+
+=09val =3D efch_read_pm_reg8(addr, EFCH_PM_DECODEEN);
+=09if (!(val & EFCH_PM_DECODEEN_WDT_TMREN))
+=09=09efch_update_pm_reg8(addr, EFCH_PM_DECODEEN, 0xff,
+=09=09=09=09    EFCH_PM_DECODEEN_WDT_TMREN);
+
+=09val =3D efch_read_pm_reg8(addr, EFCH_PM_DECODEEN);
+=09if (!(val & EFCH_PM_DECODEEN_WDT_TMREN)) {
+=09=09dev_err(dev, "Failed to enable the timer\n");
+=09=09ret =3D -EFAULT;
+=09=09goto out;
+=09}
+
+=09tco_timer_enable_mmio(addr);
+
+out:
+=09if (addr)
+=09=09iounmap(addr);
+
+=09release_mem_region(EFCH_PM_ACPI_MMIO_PM_ADDR,
+=09=09=09   EFCH_PM_ACPI_MMIO_PM_SIZE);
+
+=09return ret;
+}
+
+static int sp5100_tco_reenable(struct device *dev, struct sp5100_tco *tco)
+{
+=09int ret =3D 0;
+=09u8 val;
+
+=09if (tco->tco_reg_layout =3D=3D efch_mmio)
+=09=09return sp5100_tco_reenable_mmio(dev);
+
+=09if (!request_muxed_region(SP5100_IO_PM_INDEX_REG,
+=09=09=09=09  SP5100_PM_IOPORTS_SIZE, "sp5100_tco")) {
+=09=09dev_err(dev, "I/O address 0x%04x already in use\n",
+=09=09=09SP5100_IO_PM_INDEX_REG);
+=09=09return -EBUSY;
+=09}
+
+=09if (tco->tco_reg_layout =3D=3D efch) {
+=09=09val =3D sp5100_tco_read_pm_reg8(EFCH_PM_DECODEEN);
+=09=09if (!(val & EFCH_PM_DECODEEN_WDT_TMREN))
+=09=09=09sp5100_tco_update_pm_reg8(EFCH_PM_DECODEEN, 0xff,
+=09=09=09=09=09=09  EFCH_PM_DECODEEN_WDT_TMREN);
+
+=09=09val =3D sp5100_tco_read_pm_reg8(EFCH_PM_DECODEEN);
+=09=09if (!(val & EFCH_PM_DECODEEN_WDT_TMREN)) {
+=09=09=09dev_err(dev, "Failed to enable the timer\n");
+=09=09=09ret =3D -EFAULT;
+=09=09=09goto out;
+=09=09}
+=09}
+
+=09tco_timer_enable(tco);
+
+out:
+=09release_region(SP5100_IO_PM_INDEX_REG, SP5100_PM_IOPORTS_SIZE);
+=09return ret;
+}
+
+static int sp5100_tco_resume(struct device *dev)
+{
+=09struct sp5100_tco *tco =3D dev_get_drvdata(dev);
+=09int ret;
+=09u32 val;
+
+=09ret =3D sp5100_tco_reenable(dev, tco);
+=09if (ret)
+=09=09return ret;
+
+=09val =3D readl(SP5100_WDT_CONTROL(tco->tcobase));
+=09if (val & SP5100_WDT_DISABLED) {
+=09=09dev_err(dev, "Watchdog hardware is disabled\n");
+=09=09return -ENODEV;
+=09}
+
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

