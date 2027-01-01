Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798846139;
	b=sAP1boAYosJUi1aeizUv2SMWN0kT9+DzYOEzTeBJ6tI5QG44t2tLH5tu7itNO5cZdo7O
	 O6BlguaVnf6BpHtn5DbkYstWFEDdN3FgcGoOalFbhxbUux+WgqlzGKQAYxOffEPn+fkan
	 SGsJmKxEk/AAWAV9cdCE+vKmfLG6XIyZo8sXmcbjuSKG5TzUd0I92pa0aUM+hM/VWD3Nl
	 grU3ppQ7OcmegbVtFyzlemSnzBjkGHL4lxXq9inOBbN7Lg2tNSQWpF2+K44pnQb4zqB+W
	 6e1wKBMdHxwqQHySDkNP0Cybg9bWiUrScDP9avBhoJb4ddc8IBTvCgoM0q+ZLkQIW0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846139;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=BYqBup2EfRcSJkcWyNnXW/iIGUsskMCd/P3rj2tKhUQ=;
	b=q0CMhIWW4wce8KLFOG33MT4C/7KVudXDHcP/ImZcSlqXQfQmC03F/1khb76qh5Au4otu
	 nC+ZSzSpULKp4I0PLiMtyelEPOnUH20TtV6rcmk4XcznK9dbgTwuda37CW3FCGBUtSetk
	 npstP6jOkFYvv3Znj/EjiiC8bB4AYIOxiVM0zQWWy5IMXI/7yEDrKka33ftUIs4OBvt0h
	 UFIfmxqLZCdkFPxCuK/oxbHdSZUMzsHpxrIVYcHSG4j0Hvh19NZqDbfFr9r2YJrOKINWV
	 j0zbzNj9X31YnfrUzcUp20LXi7zUs+JqdKXS/vD3u0pm6dZwR47HpLJtanGfZJVPz3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z3VudRZz;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C81606A31F;
	Fri,  1 Jan 2027 23:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z3VudRZz
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 396E51A03D6;
	Fri,  1 Jan 2027 23:28:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E1716608D0;
	Fri,  1 Jan 2027 23:28:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7840611550051;
	Sat, 02 Jan 2027 00:28:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798846135; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=BYqBup2EfRcSJkcWyNnXW/iIGUsskMCd/P3rj2tKhUQ=;
	b=Z3VudRZzgLoRC0EqGlztDY+7OYv9voAQLAKJjOJgI1Yk/MS0hAIkI67EcRIT+4uJUl5AiG
	c38C7OfKqLvvV4PPINx5hLCYfdxxluuuoOb903yIuYP5BB5nZGS5AbwGpdb2TQXRalX5el
	AyH7AVuDl10zZUeB54KbVb35TLfqHj2PFQk5NbCaGvNK1ed1XfGGVybA6o/P1Zh9l6bC6U
	BYxXqWxFg7PE+QUPXZrNVTaYtP+lLsu6dKHbsbbYNYe87cBjpgGh8e2uXi5Gl5JzBGe7ca
	JNt4rQjb1G3psQUVGuyF+LR+6XZ6tL258ZALAibKVhr2Mcm5zod8cyHE+SAphA==
Date: Sat, 2 Jan 2027 00:28:50 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: a0282524688@gmail.com
Cc: Ming Yu <tmyu0@nuvoton.com>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Andi Shyti <andi.shyti@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org, linux-i2c@vger.kernel.org,
	linux-can@vger.kernel.org, linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v11 06/13] mfd: nct6694: Move module type macros to
 shared header
Message-ID: <20270101232850af65baa9@mail.local>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-7-a0282524688@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210091813.2572606-7-a0282524688@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On 10/12/2026 17:18:06+0800, a0282524688@gmail.com wrote:
> From: Ming Yu <a0282524688@gmail.com>
> 
> Each sub-device driver defines the module type used by its own
> commands. The upcoming HIF transport also needs to recognise
> NCT6694_RPT_MOD, as report accesses are served from a separate
> register space rather than through the command mailbox.
> 
> Move all module types into the shared header so that the transports
> and the sub-device drivers use a single set of definitions.
> 
> No functional change.
> 
> Reviewed-by: Andi Shyti <andi.shyti@kernel.org>
> Acked-by: Guenter Roeck <linux@roeck-us.net> # hwmon, watchdog
> Signed-off-by: Ming Yu <a0282524688@gmail.com>
> ---
> Changes in v11:
> - Added Guenter's Acked-by for hwmon and watchdog.
> 
> Changes in v10:
> - None.
> 
> Changes in v9:
> - Added Andi's Reviewed-by.
> 
> Changes in v8:
> - Reworded the commit message to explain why the transport needs the
>   module types.
> 
> Changes in v7:
> - None.
> 
> Changes in v6:
> - None.
> 
> Changes in v5:
> - Split from the monolithic v4 patch to follow the single logical change
>   principle.
> 
>  drivers/gpio/gpio-nct6694.c         |  7 -------
>  drivers/hwmon/nct6694-hwmon.c       | 21 ---------------------
>  drivers/i2c/busses/i2c-nct6694.c    |  7 -------
>  drivers/net/can/usb/nct6694_canfd.c |  6 ------
>  drivers/rtc/rtc-nct6694.c           |  7 -------
>  drivers/watchdog/nct6694_wdt.c      |  7 -------
>  include/linux/mfd/nct6694.h         |  9 +++++++++
>  7 files changed, 9 insertions(+), 55 deletions(-)
> 

For rtc:
Acked-by: Alexandre Belloni <alexandre.belloni@bootlin.com>

> diff --git a/drivers/gpio/gpio-nct6694.c b/drivers/gpio/gpio-nct6694.c
> index 9d51bf52e99a..b3eba9f344ef 100644
> --- a/drivers/gpio/gpio-nct6694.c
> +++ b/drivers/gpio/gpio-nct6694.c
> @@ -13,13 +13,6 @@
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
>  
> -/*
> - * USB command module type for NCT6694 GPIO controller.
> - * This defines the module type used for communication with the NCT6694
> - * GPIO controller over the USB interface.
> - */
> -#define NCT6694_GPIO_MOD	0xFF
> -
>  #define NCT6694_GPIO_VER	0x90
>  #define NCT6694_GPIO_VALID	0x110
>  #define NCT6694_GPI_DATA	0x120
> diff --git a/drivers/hwmon/nct6694-hwmon.c b/drivers/hwmon/nct6694-hwmon.c
> index 32f96867635f..fde32010a66c 100644
> --- a/drivers/hwmon/nct6694-hwmon.c
> +++ b/drivers/hwmon/nct6694-hwmon.c
> @@ -15,13 +15,6 @@
>  #include <linux/platform_device.h>
>  #include <linux/slab.h>
>  
> -/*
> - * USB command module type for NCT6694 report channel
> - * This defines the module type used for communication with the NCT6694
> - * report channel over the USB interface.
> - */
> -#define NCT6694_RPT_MOD			0xFF
> -
>  /* Report channel */
>  /*
>   * The report channel is used to report the status of the hardware monitor
> @@ -38,13 +31,6 @@
>  #define NCT6694_TIN_STS(x)		(0x6A + (x))
>  #define NCT6694_FIN_STS(x)		(0x6E + (x))
>  
> -/*
> - * USB command module type for NCT6694 HWMON controller.
> - * This defines the module type used for communication with the NCT6694
> - * HWMON controller over the USB interface.
> - */
> -#define NCT6694_HWMON_MOD		0x00
> -
>  /* Command 00h - Hardware Monitor Control */
>  #define NCT6694_HWMON_CONTROL		0x00
>  #define NCT6694_HWMON_CONTROL_SEL	0x00
> @@ -53,13 +39,6 @@
>  #define NCT6694_HWMON_ALARM		0x02
>  #define NCT6694_HWMON_ALARM_SEL		0x00
>  
> -/*
> - * USB command module type for NCT6694 PWM controller.
> - * This defines the module type used for communication with the NCT6694
> - * PWM controller over the USB interface.
> - */
> -#define NCT6694_PWM_MOD			0x01
> -
>  /* PWM Command - Manual Control */
>  #define NCT6694_PWM_CONTROL		0x01
>  #define NCT6694_PWM_CONTROL_SEL		0x00
> diff --git a/drivers/i2c/busses/i2c-nct6694.c b/drivers/i2c/busses/i2c-nct6694.c
> index 158a533dfba7..d3e2316ff53c 100644
> --- a/drivers/i2c/busses/i2c-nct6694.c
> +++ b/drivers/i2c/busses/i2c-nct6694.c
> @@ -12,13 +12,6 @@
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
>  
> -/*
> - * USB command module type for NCT6694 I2C controller.
> - * This defines the module type used for communication with the NCT6694
> - * I2C controller over the USB interface.
> - */
> -#define NCT6694_I2C_MOD			0x03
> -
>  /* Command 00h - I2C Deliver */
>  #define NCT6694_I2C_DELIVER		0x00
>  #define NCT6694_I2C_DELIVER_SEL		0x00
> diff --git a/drivers/net/can/usb/nct6694_canfd.c b/drivers/net/can/usb/nct6694_canfd.c
> index e5f7f8849a73..262b4c26c9d4 100644
> --- a/drivers/net/can/usb/nct6694_canfd.c
> +++ b/drivers/net/can/usb/nct6694_canfd.c
> @@ -18,12 +18,6 @@
>  
>  #define DEVICE_NAME "nct6694-canfd"
>  
> -/* USB command module type for NCT6694 CANfd controller.
> - * This defines the module type used for communication with the NCT6694
> - * CANfd controller over the USB interface.
> - */
> -#define NCT6694_CANFD_MOD			0x05
> -
>  /* Command 00h - CAN Setting and Initialization */
>  #define NCT6694_CANFD_SETTING			0x00
>  #define NCT6694_CANFD_SETTING_ACTIVE_CTRL1	BIT(0)
> diff --git a/drivers/rtc/rtc-nct6694.c b/drivers/rtc/rtc-nct6694.c
> index 501c364277d8..86a03f02515c 100644
> --- a/drivers/rtc/rtc-nct6694.c
> +++ b/drivers/rtc/rtc-nct6694.c
> @@ -14,13 +14,6 @@
>  #include <linux/rtc.h>
>  #include <linux/slab.h>
>  
> -/*
> - * USB command module type for NCT6694 RTC controller.
> - * This defines the module type used for communication with the NCT6694
> - * RTC controller over the USB interface.
> - */
> -#define NCT6694_RTC_MOD		0x08
> -
>  /* Command 00h - RTC Time */
>  #define NCT6694_RTC_TIME	0x0000
>  #define NCT6694_RTC_TIME_SEL	0x00
> diff --git a/drivers/watchdog/nct6694_wdt.c b/drivers/watchdog/nct6694_wdt.c
> index 57bcc1299973..94c630a9ced6 100644
> --- a/drivers/watchdog/nct6694_wdt.c
> +++ b/drivers/watchdog/nct6694_wdt.c
> @@ -21,13 +21,6 @@
>  
>  #define NCT6694_WDT_MAX_DEVS		2
>  
> -/*
> - * USB command module type for NCT6694 WDT controller.
> - * This defines the module type used for communication with the NCT6694
> - * WDT controller over the USB interface.
> - */
> -#define NCT6694_WDT_MOD			0x07
> -
>  /* Command 00h - WDT Setup */
>  #define NCT6694_WDT_SETUP		0x00
>  #define NCT6694_WDT_SETUP_SEL(idx)	(idx ? 0x01 : 0x00)
> diff --git a/include/linux/mfd/nct6694.h b/include/linux/mfd/nct6694.h
> index 2022b8fcc096..d752708c2a8d 100644
> --- a/include/linux/mfd/nct6694.h
> +++ b/include/linux/mfd/nct6694.h
> @@ -8,6 +8,15 @@
>  #ifndef __MFD_NCT6694_H
>  #define __MFD_NCT6694_H
>  
> +#define NCT6694_HWMON_MOD	0x00
> +#define NCT6694_PWM_MOD		0x01
> +#define NCT6694_I2C_MOD		0x03
> +#define NCT6694_CANFD_MOD	0x05
> +#define NCT6694_WDT_MOD		0x07
> +#define NCT6694_RTC_MOD		0x08
> +#define NCT6694_RPT_MOD		0xFF
> +#define NCT6694_GPIO_MOD	NCT6694_RPT_MOD
> +
>  #define NCT6694_VENDOR_ID	0x0416
>  #define NCT6694_PRODUCT_ID	0x200B
>  #define NCT6694_INT_IN_EP	0x01
> -- 
> 2.34.1
> 
> 

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
