Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720131;
	b=mkKGBECcEbwxKAD2cUr4w/xwOVAaWYcATs9PCZHnij0h5PRIz3KebogziD+Q5nh42FYU
	 BnMjQxyntNRKyMnYkC09eBxfWzqnaUkRDIlLvOQOuCZ3LGnYLn9OK0tXNuM1khV11sHq/
	 Lrc20AnlNueGyclSv90wtbzuADoxY4iwLS2f2zy7IezLNX9GWJGRXjNqiH8q4/xGhiA5o
	 G0xk5zRo1P8Qq3SYHnnP0cQ4CYBFgSYQzKaIfjVZW/EuOy3fJG2Y9O4hVZfUOGENE84L5
	 zQm2uZdnwLK4E5A86prDsy7a9fjY2DeDp4PRQLxVQWoQOwz2bADYA3ON0DPJJujwQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=Jf1PNmWa2qqTO10mFIZfTTHo9c4UNDI9hmzVLBB26n9NUnpjb1MESlwMslOIn89Qdhkd
	 MNFfmtYt4RD10H7s8lksr03c8+fWhCx6ianSdJhSEcVJeRXuTKXOdo9YN7jW2+qf10UT+
	 rFaaiJH4SkOvv8lWjRBFBfi8SQYv+wVwAoMITPh/Z+k9o0Q8/Eik7+jx3qar6Z0qhthnr
	 Jg/U5GKqzXQ/WSlvZweZQUHheF+iY+tGW6Yy726bx8zdX2ZwLaQJZI+Y3IEWW+TK9P2wC
	 al8jUuUJUThNyRhPRaTkq5SrfNRij5RoPwOsuZ9GiNkxRImvWluPbwi8PR9DWI0jC1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9CB606A33C
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9CB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso7682464eec.0
        for <linux-watchdog@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=UlNAx2ucdQTc4GgwGgOQ2fLgmmhZapNmYIwCbsICDNopnWDY4dEq0pS3MiGKFwidWb
         bUiR4JcHaQY/ALtpd/thAXk+9Si53vkhdsDnJjoMONrG76wxxZIK2u78nne7hqFaY2oz
         SFZlGspPMnPZJIe56Oa0iOb3+bB4Kr495hwQunEDIMcSEGWRGAKyZt5fTh1hLWSWW75R
         8LQ32haEVxhpY6vFckJyDXxqi8UuupGDEnOjJeoi5agASYH7YjVHVwSEzidPlY/nVzTM
         H125FGCXTi3jtQsX95/5Mejg7Cq02GOPtYh8TmxynE8I93DnYShknxJJuuN4LZad10WR
         evcw==
X-Forwarded-Encrypted: i=1; AL+hErFZ/s75PsLJZRzMHizsgcDAN5PHhGlykGmwCa4wqYOvdn0lsLB8sZ0ju6hy/LgHz96puIPE0E29PldoJQ5wYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtDZWEMTL3Lrs44n8G76UT8sQ9+xZgheP1qNOXOouAvaN1L/ad
	4r0nWh7KdJ6+Ae+29JtpsIt3Om0ONsumGdh9WzXQ/nn5uHFS3IfueHQ=
X-Gm-Gg: AZFdTZel5GoU/03egvaFmVEzm3vgI+bF1/ryLXh0v8hZ37zIrs82XAQUHffT50TuVT/
	eTU1rHLRTQ8tpxzEdAdpJQdYmtWUxz7xFWHAawwmdHoEO0JP8WOh/uHm7AKkjfH2G1qpn7y44u+
	YvkXSxm1GAuib51dMsx9VSgwGQe5lcz8ee4C89BDz8m/Vfx8SW76s/oSPkBDuFHSIn9Fy4u6dWx
	MqTQnX4V+Aci2qA0EExfRzGoBUE3dVOOtBGpHCm8A9g/d+ysGCCi8wxzNn4xQR2wEENkGZwEYXe
	uJN7iddqOXq7eKPwu6X0DSsCzPaJjjhdGAkVpfR+kpyMOgWwNADnapurQBqOG2vuju9TyTkgn06
	bV9Ew0USPP50iPC7FUmrf+rejYo1gJmhPuNy3ym/wqs+xvE8hLDYo3trDl0XE6tMH9Wo7+yD6Si
	OgApdf1cN+pSfyabU+1pujtB2+IOmkN6TZRa2jxvRtwhR28r3WuIcAk3EcPrHme0TsEUsraFMY0
	2Sqvebg/qeJ0PjXyrMqlcdxQjlfUj47CXbP4v4pPZUbQQYrVdmq0+wT1EI1xmrvdKiMF3ZHsPHz
	MVWjxPWifiDe/QH3pY/JwJyNDYjXNjNFJkxOEZbIAdDdv6SShN/9bbTiim9LufSQsA==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
