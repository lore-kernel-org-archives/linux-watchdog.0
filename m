Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666685;
	b=ckLYiW/OYN3mlNxh+gm8UrGZz9Qh3lZTmGK3mWn4zSlCoOTuZ5MOzrtppKiIhT+KtFIF
	 hYwhV5m53dni/ssdQQW35NpRFpCClAWB0H3ogXwV3bJATEqPMmjq07dPqny80TDPKdEKe
	 i6KqjBTiy4uLr98HcZapfu7jfSjjJ1tQxXV2Pfb+UrqWAhIKXX5EtFqJihjFkmf7QjNMO
	 CnbDGZuxcRy8lKNqKBXUhF8uG1cIhtyH/3VQA2tzbTlJvrixg2GlvGUw0WSfkRbzq+6+U
	 npp4o6VRLAolKvnkwozSF+30FQ8xwEq9tu3CyMTfpXRQxQPsSDhJ8hZS6gNiYbOxBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=62bqhMLJPM5yHgwc3w1bM/XK5/B8Xubb1ovzXni2XEs=;
	b=riaGOFDwQWEc+zE6bkoUnFI68wXZTqr3HlWXeM32DwkqvVbrA3RKwgZZjByn5T4WweSx
	 TogcBUmhm6fmPdkG5H3npvLHN1eRaxnfsS43dzLq0TC76lN8I131ccx+pLQQGexG/SQjw
	 cqh9BBumEqDIhnhVJBGFuFJns34+PAMoDq8DR2/zmgbN58O0eOwxfCBWMHFx6H1HYlkK+
	 2RUU8gBWgZAUgV+2rpLMdB425TbTnsP1aoDDEttWyYu8fKtaOq/27Me5CL+Ilq09zOb84
	 Rvoq1nBk5Zm4o0ny20qnqdV/RtUi1K6GnRpTNkkXxE4RZEP/Pdja7hoKROsJnCTmnkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guYhfHcI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2CC606A32D;
	Mon,  7 Dec 2026 18:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guYhfHcI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A989D1F00936;
	Mon,  7 Dec 2026 18:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666685;
	bh=62bqhMLJPM5yHgwc3w1bM/XK5/B8Xubb1ovzXni2XEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=guYhfHcILqaWfJcerLksEdqJrgeQePJFGrV56PFFcXEM2s1mPXJTWT27Nu6cAO363
	 VtCQ1zNEw4g1XGfJjOjBrb3qM5KetUqh9eF4oVbwS3kh38hk/zxDPh2PjG1L6GeCTV
	 zq+Xyp9ouZoqFNZPZZKnxGtRwekmroGLBn90L/hGJuYqzDa9Njm+unV3oDYOXE9bma
	 Z0i/oXqGbMAWtBwAoDBUWv1G0tGMojNCSXXouhMcFWwsfxkGerYcvRniVS+hQtApDc
	 p7MAg3MFIgEK/q7UNJNFit5P07PKUCpGwRXuyVrD//qHRZGpulIPA7fhExxQ8QPWZG
	 OLPF+7Ae+fbcQ==
Message-ID: <sashiko-outbox-254686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/6] gpio: add a driver for Advantech EIO GPIO
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramiro Oliveira" <ramiro.oliveira@advantech.com>
Cc: mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-watchdog@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261207-upstream-v3-v3-2-edf087ac8ae3@advantech.com>
References: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
 <20261207-upstream-v3-v3-2-edf087ac8ae3@advantech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:04:44 +0000
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] gpio: eio: 32-bit avail bitmask overflow and valid_mask
  truncation
- [Medium] gpio: eio: missing MODULE_ALIAS prevents automatic module
  loading
- [Medium] gpio: eio: unvalidated firmware bit index shifted in
  check_pin()
- [Medium] gpio: eio: wrong chip.parent in gpio_probe() breaks module
  pinning
- [Low] gpio: eio: missing little-endian conversion in check_pin()
- [Low] gpio: eio: misplaced and unordered CONFIG_GPIO_EIO in Kconfig
--

commit 446b3d3a6d2152a7f68b103de7d64c99ccdd4745
Author: Ramiro Oliveira <ramiro.oliveira@advantech.com>

gpio: add a driver for Advantech EIO GPIO controller

This commit adds a GPIO controller driver for Advantech EIO embedded
controllers that communicates with the hardware through the eio_core PMC
interface and registers as a child platform driver of the eio_core MFD
driver.

> diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
> index 20c01eb8a12c6..b78ff33d92891 100644
> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -335,6 +335,12 @@ config GPIO_DWAPB
>  	  Say Y or M here to build support for the Synopsys DesignWare APB
>  	  GPIO block.
> =20
> +config GPIO_EIO
> +	tristate "Advantech EIO GPIO"
> +	depends on MFD_EIO
> +	help
> +	  Say Y or M to build support for Advantech EIO GPIO block.
> +
>  config GPIO_EIC_SPRD
>  	tristate "Spreadtrum EIC support"
>  	depends on ARCH_SPRD || COMPILE_TEST

[Severity: Low]
Should GPIO_EIO live under the "MFD GPIO expanders" menu rather than
"Memory mapped GPIO drivers"?  This driver depends on MFD_EIO and uses
eio_core_pmc_operation() rather than MMIO registers, and placing it
before GPIO_EIC_SPRD also breaks alphabetical order.

> diff --git a/drivers/gpio/gpio-eio.c b/drivers/gpio/gpio-eio.c
> new file mode 100644
> index 0000000000000..3681f11fc7446
> --- /dev/null
> +++ b/drivers/gpio/gpio-eio.c

[ ... ]

> +static int check_pin(struct device *dev, int pin)
> +{
> +	int bit, group, ret;
> +	u16 data;
> +
> +	/* Get pin mapping */
> +	ret =3D pmc_read(dev, EIO_GPIO_MAPPING, pin, &data);
> +	if (ret)
> +		return ret;
> +
> +	if ((data & 0xFF) >=3D ARRAY_SIZE(group_map))
> +		return -EINVAL;
> +
> +	group =3D group_map[data & 0xFF].group;
> +	bit   =3D data >> 8;
> +
> +	/* Check mapped pin */
> +	ret =3D pmc_read(dev, EIO_GPIO_GROUP_AVAIL, group, &data);
> +	if (ret)
> +		return ret;

[Severity: Low]
Does check_pin() need little-endian conversion for these two-byte PMC
reads?  eio_core_pmc_operation() copies payload bytes sequentially in
wire order (decoded as little-endian in eio_core.c), so reading directly
into host-endian u16 data swaps the group/bit bytes and availability
mask on big-endian hosts.  Reading into __le16 and converting with
le16_to_cpu() would make this endian-safe.

> +	return data & BIT_ULL(bit) ? 0 : -EOPNOTSUPP;
> +}

[Severity: Medium]
Can BIT_ULL(bit) shift out of bounds here?  bit is extracted from the
upper byte of the firmware response (0..255) without checking that it is
less than 16, so a value >=3D 64 triggers undefined behavior (and wraps
modulo 64 on x86-64, potentially marking an invalid pin available),
while values 16..63 test past the 16-bit width of data.  Checking
bit >=3D BITS_PER_TYPE(data) before the second read and using BIT(bit)
avoids this.

> +static int gpio_init(struct device *mfd, struct eio_gpio_dev *eio_gpio)
> +{
> +	int ret, i;
> +
> +	ret =3D check_gpio_dev_available(mfd);
> +	if (ret)
> +		return dev_err_probe(eio_gpio->dev, ret, "GPIO device not available");
> +
> +	eio_gpio->avail =3D 0;
> +
> +	for (i =3D 0 ; i < EIO_GPIO_MAX_PINS ; i++) {
> +		ret =3D check_pin(mfd, i);
> +		if (ret)
> +			continue;
> +
> +		eio_gpio->avail |=3D BIT(i);
> +		eio_gpio->max =3D i + 1;
> +	}
> +
> +	return eio_gpio->max ? 0 : -EOPNOTSUPP;
> +}

[Severity: High]
Can eio_gpio->avail |=3D BIT(i) overflow on 32-bit kernels?
EIO_GPIO_MAX_PINS is 48, while avail in struct eio_gpio_dev is a single
unsigned long (32 bits on 32-bit builds, and neither MFD_EIO nor
GPIO_EIO depends on 64BIT).  For i in 32..47, BIT(i) shifts 1UL past its
width, causing undefined behavior and wrapping onto bits 0..15 on x86-32.

On 32-bit builds with ngpio > 32, eio_gpio_init_valid_mask() also only
writes the first word via *valid_mask =3D eio_gpio->avail, leaving
valid_mask[1] pre-filled with 1s from gpiochip_allocate_mask() and
exposing unavailable pins 32..ngpio-1 as valid.  Using
DECLARE_BITMAP(avail, EIO_GPIO_MAX_PINS) with __set_bit() and
bitmap_copy() in eio_gpio_init_valid_mask() fixes both issues.

[ ... ]

> +	eio_gpio->chip.parent =3D dev->parent;
> +	eio_gpio->chip.ngpio =3D eio_gpio->max;
> +	eio_gpio->chip.label =3D KBUILD_MODNAME;
> +	eio_gpio->chip.owner =3D THIS_MODULE;

[Severity: Medium]
Does setting chip.parent to dev->parent leave the gpio-eio module
unpinned while GPIO lines are held?  In gpiochip_add_data_with_key(),
gc->parent->driver->owner takes precedence over gc->owner:

drivers/gpio/gpiolib.c:gpiochip_add_data_with_key() {
    ...
	if (gc->parent && gc->parent->driver)
		gdev->owner =3D gc->parent->driver->owner;
	else if (gc->owner)
		/* TODO: remove chip->owner */
		gdev->owner =3D gc->owner;
    ...
}

Because dev->parent is bound to eio_driver (whose driver.owner is NULL,
and would belong to eio_core rather than gpio-eio even if set),
gdev->owner becomes NULL and gpiod_request() calls try_module_get(NULL).
rmmod gpio-eio can then succeed while lines are in use, breaking active
consumers with -ENODEV, and gpiochipN is also parented under eio_core in
sysfs instead of the gpio_eio platform device.  Setting chip.parent =3D dev
and retrieving dev->parent via gpiochip_get_data(chip) in the callbacks
avoids this.

[ ... ]

> +static struct platform_driver gpio_driver =3D {
> +	.probe  =3D gpio_probe,
> +	.driver =3D { .name =3D KBUILD_MODNAME, },
> +};
> +
> +module_platform_driver(gpio_driver);

[Severity: Medium]
Is a MODULE_ALIAS("platform:gpio_eio") (or MODULE_DEVICE_TABLE) missing
here?  eio_core registers the child cell with MFD_CELL_NAME("gpio_eio"),
which emits MODALIAS=3Dplatform:gpio_eio, so without a matching alias
gpio-eio will not autoload when built as a module.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream-v=
3-v3-0-edf087ac8ae3@advantech.com?part=3D2
