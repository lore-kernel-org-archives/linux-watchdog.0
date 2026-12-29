Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576552;
	b=VjwQvwUT9Lcqej8gDQBSeVodhdyZ+i8R34kOpFwIe4RHBPQ2RK6LZvz6MC27GLqN8WjH
	 vXVifYCj6qTwIj/eijIcrB4D3APJDlG4X0qNQD4+aExUdfF7XKAvJOz3sRzeQMLXTR4IY
	 IW2JhTxnAEJyGMgm0xx3HMxUejGUJdJyYmKdQHkHYq4iyYmsxENIqSvPYt9dBIdHLSQqx
	 f9TrEg3EnnvFw+jz242umLQyzRkZPFMPhnCb83yDQ2XU6sWOXjOxvIaEQ3rV0qDJTQHr9
	 lHw67IsD96aH0+d5aX14lygCTPbvIw5EvJbu+mRz8VYs1nKcpD06iuhmZGvYn/QWxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+1M42YqF4FCs9M59yabAl6repg8ueLX49+Ilpc4NFKk=;
	b=XlFyAJrufmcYyt/Z4pavbCHYxnCBQMt1O4WrufbP1naIx0+zUBLLWATvoayi/L7JlJor
	 VApmy9dV0DTFSjdKhU4BegZ8zMoTnGP6wwT2W1zJznAAtpKRVKbVqYahUMU9AsQrR92vS
	 /iiCo5CKN7EfDZ3L4x+Hq70m67t1PHNj3ieIa8hnYs2iUDLWgP9lzjq5cTdj+uHfjF07B
	 oiSwsQRw/gIfJ2Pky1cuUHMkbm+VUtUdPwL7/VTtG9AuxPnJwwNcqiIV66GXBF7shOqkg
	 eGqOS8NAGbnf5YU155s97kRJPkVE6v8eUUoc1Y4cdUW288yg9WMd6YKnV/7yoVFhUUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgwntkBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D907606A31F;
	Tue, 29 Dec 2026 20:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgwntkBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51FB11F000D9;
	Tue, 29 Dec 2026 20:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576551;
	bh=+1M42YqF4FCs9M59yabAl6repg8ueLX49+Ilpc4NFKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lgwntkBK9T8xpjR1+cmYXOR/09beUz1Mv7xGBhzPEEkgbXZQ4FMCh+hM21xxY3VwZ
	 AMgPNySJ0rKx810yXLs+KWUS+p6CNfM3oAkULkNTpNQCUnTTfoixMQmglm74NbHf8s
	 ChhaEGE/RK7rN+J41UbTnXnHsyF1QMJQbkZBXBs6iFxhiXxhk0RNUIExGp4iIOvjGz
	 EZ4ci1MrQ3htSifm2dPS9z8FiiPm1X6tW5tZP9TfxBTF8SljSROrrqaLq/fTQCntu+
	 3AJDA/kauHU1AOX4WVd3qnLAfQ71J4nQYOejrGayjTlGgGoR2GMPUmgoraxvm9k/5k
	 2Kp1fGahfkAHw==
Message-ID: <sashiko-outbox-292068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/12] soc: samsung: exynos-pmu: Add support for gs301
 and gs401
Reply-To: sashiko-reviews@lists.linux.dev
To: "Trijal Saha" <trijalsaha2012@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-watchdog@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229201955.731569-10-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
 <20261229201955.731569-10-trijalsaha2012@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 20:35:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: samsung: exynos-pmu: missing rd_table on gs301 allows
  SError reads
--

commit a80331289c91ef9da2cfac08b2ca06ef74b004ae
Author: Trijal Saha <trijalsaha2012@gmail.com>

soc: samsung: exynos-pmu: Add support for gs301 and gs401

This commit adds support for the Google Tensor G3 (gs301) and G4 (gs401) PMU
using the secure regmap path, and adds a no_clkout flag to skip instantiati=
ng
the exynos-clkout MFD child device.

> diff --git a/drivers/soc/samsung/gs101-pmu.c b/drivers/soc/samsung/gs101-=
pmu.c
> index 17dadc1b9c6ec..a49db8ec0e729 100644
> --- a/drivers/soc/samsung/gs101-pmu.c
> +++ b/drivers/soc/samsung/gs101-pmu.c
> @@ -329,6 +329,11 @@ const struct exynos_pmu_data gs101_pmu_data =3D {
>  	.wr_table =3D &gs101_pmu_wr_table,
>  };
> =20
> +const struct exynos_pmu_data gs301_pmu_data =3D {
> +	.pmu_secure =3D true,
> +	.no_clkout =3D true,
> +};
> +
>  /*
>   * Tensor SoCs are configured so that PMU_ALIVE registers can only be wr=
itten
>   * from EL3, but are still read accessible. As Linux needs to write some=
 of

[Severity: Medium]
Can leaving rd_table unset in gs301_pmu_data trigger an SError on reads?

While writes go through EL3 firmware, regmap_smccfg binds reg_read to
tensor_sec_reg_read(), which performs a direct MMIO read via
pmu_raw_readl().  With rd_table NULL, regmap_readable() treats every 4-byte
offset up to max_register as readable.

Reading the regmap debugfs registers file calls regmap_read_debugfs() ->
regmap_read() across unimplemented PMU register holes.  This raises an
SError and halts the system, as noted in commit 1fce7e4d6c42 ("soc: samsung:
exynos-pmu: allow specifying read & write access tables for secure regmap").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229201955.7315=
69-1-trijalsaha2012@gmail.com?part=3D9
