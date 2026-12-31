Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713827;
	b=ACjLqvtcYyEPcYWcgdz6MSxreJQgTvXe4rh6yrAgFfqmZ0eSbLuSa8RphxUSr3tFktdB
	 qxMfbRXHFQGI1dicwkUXR8+x7/LUwBaSxds1GPVNoSuos6xfxl0fYIr9B5IRLgniVVTH6
	 v04fYJ0kSufS5u25o6T8hn8PlvxrV2i1sbp8hCvHbhiy6J5B82qIdluDniGjr3xEnh1L7
	 b6h5LyQJHLVb/vOinrVjbXhtXaMniuD6s1IAvaRmoGlbrnu+I3XwtB0MJh8lysAH8apLJ
	 NDXqdQ0lwOta7OkyG92hIRcxeSfz8ub7YiK0rQJT621Fyt1Juh0nTzqOapJXR6j009g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713827;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iJL0ZR0V/v1OekTZiyuAn8cwZreOuqr3meH0C/yVv08=;
	b=Ktpcn0+4+ZOSB2G94/HOOO+vLC0HTO48NJZrXlugDgD9ELpwS1k1QfOFYXxL2uOaL6aq
	 mNT5ogLW28DVB7m/8rkndb/3COAlPO9shKOZN82SuxVDZ33QXO40owMcoq3xcpQTTqgnQ
	 HHv2ock2GqwfKvjERvkL9VNHNEFqLWOZqvawzB6YR243wsfMD51kRbEgV3go0dRg8+YW3
	 jzTD2zfQgVB8eMheo83PGlDFr4vWfpYQRp7encMplfFDT50SKsW3IsyHR3gVFDDl/+q7R
	 qX36GoBGvcH4j+DxOuGSZKneLkzMEljdDRdAgY92qS3awb3Bwit4BcSgiQSvkJVET+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+JxZdK5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4E5606A695;
	Thu, 31 Dec 2026 10:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+JxZdK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04C31F000DB;
	Thu, 31 Dec 2026 10:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713827;
	bh=iJL0ZR0V/v1OekTZiyuAn8cwZreOuqr3meH0C/yVv08=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M+JxZdK5HRI56WsUs+lQfu0PALr6W4VxGmzQDAnDaga/AI7qMCxxwORMUr1r3EmVy
	 M1fD9XGhFGolQzKy6cWPIB1pDyCGkuMx38iK9bH9CuWtPxRj6KCr6FKv6x4aE1+bnK
	 ACgG4XBygiyqdJDJL3xybD1N+lGGmkBNApfEbg+VHqaIuk4uAKU01YCYIcSkCd3r57
	 9hR7d8vMNwEdCDkDmOGgQBq7h3RJSQFC96g4+Yr2bcNfRyFRkV7DJuzTNAFZyHLLs8
	 hMXdRjaXGpzxGga5Px2Z8r7n8jShSG5tgH8vB5yw1N17N747GIETxQRn9PnqEnDFNp
	 BQ8lF+WxdMXJA==
Date: Thu, 31 Dec 2026 11:43:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Lee Jones <lee@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Manuel Stocker <mensi@mensi.ch>, Bevan Weiss <bevan.weiss@gmail.com>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Jonas Jelonek <jelonek.jonas@gmail.com>, mfd@lists.linux.dev, 
	linux-watchdog@vger.kernel.org, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] mfd: simple-mfd-i2c: Add Hasivo switch management MCU
Message-ID: <20261231-fossa-of-sudden-tranquility-0c18e7@quoll>
References: <20261230200308.1903379-1-github@szelinsky.de>
 <20261230200308.1903379-4-github@szelinsky.de>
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
Content-Disposition: inline
In-Reply-To: <20261230200308.1903379-4-github@szelinsky.de>

On Wed, Dec 30, 2026 at 09:03:06PM +0100, Carlo Szelinsky wrote:
> The management MCU on Hasivo switches is a plain I2C device with 8-bit
> registers. It needs no special setup, so the simple MFD I2C driver is
> enough.
> 
> Add MFD_HASIVO_MGMT_MCU, which selects the simple MFD I2C driver, so
> that the watchdog and hwmon drivers can depend on it. Add cells for the
> watchdog and for the temperature and fan sensors. Their drivers follow
> in this series.
> 
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
> ---
>  drivers/mfd/Kconfig          | 12 ++++++++++++
>  drivers/mfd/simple-mfd-i2c.c | 11 +++++++++++
>  2 files changed, 23 insertions(+)
> 
> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 86174dcacbb3..1e865343e99a 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -1517,6 +1517,18 @@ config MFD_SIMPLE_MFD_I2C
>  	  sub-devices represented by child nodes in Device Tree will be
>  	  subsequently registered.
>  
> +config MFD_HASIVO_MGMT_MCU

Where do you use MFD_HASIVO_MGMT_MCU?

> +	tristate "Hasivo switch management MCU"
> +	depends on MACH_REALTEK_RTL || COMPILE_TEST

Why does this depend on MACH_REALTEK_RTL? Is this a part of actual SoC?

Best regards,
Krzysztof

