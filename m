Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670290;
	b=Qp9XZzxcXRXapQ4O3DrHvcTWAJer6Jy1RKpZ67kjdTXE3muuoArICdFZjukimWYhTsjs
	 H46cKOp+RJTuhqMevFqvoiERbudB4wTjEyY2kGftjbK4C3cQ2BCM8NIr7/DiyjxZBo+vM
	 VOoJHn5yXIfYxn6R3Km1ocf2blkle5sWUzW7iMnJjv7DmQkKrIqsv32gBRNjT7QOluILM
	 PFOdxi6P77BmjSIFLCyL37AV2h/PK0czSt6eAXoG4pPfN0ubYuEoI33dDSWYLvZ4lSQKR
	 etUPxdQtIM9Y20zTuVHv+wpPBXC0ekd0EdzRAY2pdfi6meINTM9qbEGtEu/lxl2pOXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hQRlN46iBdfbDEAoOQ1cyxl9EvEaYmZuwiHzPjTyQsA=;
	b=bOOHYYUkuvuxr78oXwRidg0doh8Z15LPEJUyzLUBsh+R53e9iYKfKBzKLqoqthiOk3Io
	 /dMqVmFIx6dyVRXmnF7djQph7oL6pL3qKMyJiLempdrLw7X+iah7PgS7pUzVYJjGPm0kS
	 Llo/yF3yGOBBKk+WWoXVSYluCKn9kh46N4XsCSswUKJ2B4VEBu3z4YOFmP1yUv+cZQKkx
	 As0eod1fibxKY0FZPYnx6S+wJGveH2nuXShNp+KDZsbYwDGn+P/Ni7LuOWciWwnvjyN1V
	 sdOBr4xjJSwKOBYzYp38MAkaoPgi7fkcApL/AGm97dR5Z6Tc5BXiRJKhrrjsOf4i/aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAVkg5WJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7327B606A339;
	Mon,  7 Dec 2026 19:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAVkg5WJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CEFB1F00A11;
	Mon,  7 Dec 2026 19:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670290;
	bh=hQRlN46iBdfbDEAoOQ1cyxl9EvEaYmZuwiHzPjTyQsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lAVkg5WJX6dVYGlLWdO1qktHdjcUlLYrCUGzS9dRPP/0h9J//3TjzheVyb7xexoL5
	 63jGSezvkDP6KtW1MSSzLU9ILwWebnygCiyG2yKPEepPQGTN1emY++VMrJ50+2Sfwr
	 Mp/ZPR8NT8E2nLqpliq2eiXwje9aaVYAiFPzEvbIl9fOa7fA7zK9BULpMS+Ne7BnJk
	 hLeO0+i5SkyNdZSo2P/OWDKJwHhqgREm0aRywxUvmGT05EFyahMEr8XeEqg+EN1tdk
	 G6L2as3HGHBB8bfksqcfOD8jrKWcVFSGPKazOnyNVt/d7s4UhTytxR3GOkyHsuNOdT
	 obcZ3syiiwCrA==
Message-ID: <sashiko-outbox-254816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] backlight: add Advantech EIO Backlight driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramiro Oliveira" <ramiro.oliveira@advantech.com>
Cc: mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-watchdog@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261207-upstream-v3-v3-5-edf087ac8ae3@advantech.com>
References: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
 <20261207-upstream-v3-v3-5-edf087ac8ae3@advantech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:04:49 +0000
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] backlight: eio_bl: 1-byte PMC read into int props->brightness
  in bl_init()
- [Medium] mfd: eio_core: pmc_clear() checks IBF instead of OBF before
  draining data
- [Medium] backlight: eio_bl missing platform module alias for
  autoloading
- [Medium] backlight: eio_bl bl_probe() returns 0 on failure and leaks
  devm memory
- [Low] backlight: eio_bl bl_init() performs unused PMC reads into
  write-only fields
--

commit 65660d8d4e76ee3f41e442c21d9faf2c0c03ec23
Author: Ramiro Oliveira <ramiro.oliveira@advantech.com>

backlight: add Advantech EIO Backlight driver

This commit adds a backlight controller driver for Advantech EIO embedded
controllers, communicating through PMC operations provided by the eio_core
MFD driver.

> diff --git a/drivers/video/backlight/eio_bl.c b/drivers/video/backlight/e=
io_bl.c
> new file mode 100644
> index 0000000000000..95bd963d7a219
> --- /dev/null
> +++ b/drivers/video/backlight/eio_bl.c
> @@ -0,0 +1,214 @@

[ ... ]

> +static int pmc_read(struct device *mfd, u8 ctrl, u8 dev_id, void *data)
> +{
> +	struct pmc_op op =3D {
> +		.cmd       =3D PMC_BL_READ,
> +		.control   =3D ctrl,
> +		.device_id =3D dev_id,
> +		.payload   =3D (u8 *)data,
> +		.size      =3D (ctrl =3D=3D BL_CTRL_FREQ) ? 4 : 1,
> +	};
> +
> +	return eio_core_pmc_operation(mfd, &op);
> +}

[Severity: Medium]
Does pmc_clear() in the parent MFD driver check the wrong status bit before
draining stale EC output?

Every pmc_read() and pmc_write() calls eio_core_pmc_operation(), which calls
pmc_clear() from commit "mfd: add Advantech EIO driver":

drivers/mfd/eio_core.c:pmc_clear() {
	...
	/* Check if input buffer blocked */
	if ((pmc_read_status(dev, id) & EIO_PMC_STATUS_IBF) =3D=3D 0)
		return;

	/* Read out previous garbage */
	if (regmap_read(eio->map, eio->pmc[id].data, &val))
	...
}

When a previous EC transaction times out or leaves an unread byte waiting in
the output buffer (OBF set, IBF clear), pmc_clear() returns early without
reading pmc[id].data.  The next backlight read then immediately sees OBF set
and consumes the stale byte instead of the new command's response.  It looks
like pmc_clear() should test EIO_PMC_STATUS_OBF instead of EIO_PMC_STATUS_I=
BF.

[ ... ]

> +	ret =3D pmc_read(dev, BL_CTRL_DUTY, id, &props->brightness);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can this 1-byte PMC read corrupt props->brightness?

props->brightness is a 4-byte int initialized to THERMAL_MAX (100) in
bl_probe(), and pmc_read() writes only a single byte to
((u8 *)&props->brightness)[0].  Because neither MFD_EIO nor BACKLIGHT_EIO
restricts builds to little-endian architectures, on big-endian hosts this
overwrites the most significant byte while leaving 0x64 in the low byte,
corrupting the initial brightness.

Even on little-endian hosts, skipping a local u8 temporary and not clamping
to THERMAL_MAX allows an EC value above 100 to leave props->brightness above
props->max_brightness.  Separately, the BL_CTRL_FREQ read below writes a
4-byte little-endian EC payload directly into host-endian u32
eio_bl->bri_freq without le32_to_cpu().  Reading BL_CTRL_DUTY into a local
u8 and clamping it to THERMAL_MAX would avoid the endianness and bounds bug=
s.

> +
> +	ret =3D pmc_read(dev, BL_CTRL_INVERT, id, &eio_bl->bri_invert);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D pmc_read(dev, BL_CTRL_FREQ, id, &eio_bl->bri_freq);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D pmc_read(dev, BL_CTRL_ENABLE_INVERT, id, &eio_bl->bl_power_inve=
rt);
> +	if (ret)
> +		return ret;

[Severity: Low]
Are these three PMC reads needed if bri_invert, bri_freq, and bl_power_inve=
rt
are never read anywhere in the driver?

Each pmc_read() holds the parent MFD's shared eio->mutex across polled byte
transfers, and an EC error on any of these unused controls aborts backlight
registration.  Dropping these reads and the write-only fields (along with
status and enabled, which are only used locally in bl_init()) would also let
pmc_read() and pmc_write() take a fixed 1-byte u8 * instead of void *.

As minor cleanups, BACKLIGHT_EIO in drivers/video/backlight/Kconfig
redundantly depends on BACKLIGHT_CLASS_DEVICE inside an existing
if BACKLIGHT_CLASS_DEVICE block, linux/uaccess.h, linux/mfd/core.h, and the
BL_ENABLE_* macros are unused, and THERMAL_MAX is a misleading name for the
maximum backlight duty.

[ ... ]

> +		eio_bl =3D devm_kzalloc(dev, sizeof(*eio_bl), GFP_KERNEL);
> +		if (!eio_bl)
> +			return -ENOMEM;
> +
> +		eio_bl->mfd =3D dev->parent;
> +		eio_bl->id  =3D id;
> +
> +		ret =3D bl_init(eio_bl, id, &props);
> +		if (ret) {
> +			dev_dbg(dev, "%d No Backlight %u enabled!\n", ret, id);
> +			continue;
> +		}
> +
> +		snprintf(name, sizeof(name), "%s%u", pdev->name, id);
> +
> +		bl =3D devm_backlight_device_register(dev, name, dev, eio_bl, &bl_ops,=
 &props);
> +		if (IS_ERR(bl)) {
> +			ret =3D PTR_ERR(bl);
> +			if (ret =3D=3D -EPROBE_DEFER)
> +				return ret;
> +
> +			dev_err(dev, "register %s failed: %d\n", name, ret);
> +			continue;
> +		}
> +	}
> +
> +	return 0;

[Severity: Medium]
Should bl_probe() return an error when no backlight channel is registered,
and free unused eio_bl allocations?

If bl_init() fails or devm_backlight_device_register() returns an error oth=
er
than -EPROBE_DEFER, the loop continues without calling devm_kfree(dev, eio_=
bl)
and bl_probe() still returns 0.  On boards with no enabled backlight channe=
ls
or on registration failures, bl_driver stays bound with zero backlight
devices registered and the abandoned eio_bl allocations remain pinned in
devres until unbind.  Freeing eio_bl on skip (or allocating after bl_init())
and returning an error when no backlight was registered would fix both.

[ ... ]

> +static struct platform_driver bl_driver =3D {
> +	.probe  =3D bl_probe,
> +	.driver =3D {
> +		.name =3D "eio_bl",
> +	},
> +};
> +
> +module_platform_driver(bl_driver);
> +
> +MODULE_AUTHOR("Wenkai Chung <wenkai.chung@advantech.com.tw>");
> +MODULE_AUTHOR("Ramiro Oliveira <ramiro.oliveira@advantech.com>");
> +MODULE_DESCRIPTION("Backlight driver for Advantech EIO embedded controll=
er");
> +MODULE_LICENSE("GPL");

[Severity: Medium]
Will eio_bl autoload when CONFIG_BACKLIGHT_EIO is built as a module?

eio_core registers this child via MFD_CELL_NAME("eio_bl"), which emits a
MODALIAS=3Dplatform:eio_bl uevent, but bl_driver has neither
MODULE_ALIAS("platform:eio_bl") nor a platform_device_id table with
MODULE_DEVICE_TABLE(platform, ...).  Without one, udev/kmod cannot load
eio_bl.ko automatically when eio_core probes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream-v=
3-v3-0-edf087ac8ae3@advantech.com?part=3D5
