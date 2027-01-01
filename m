Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810181;
	b=vr8T4v13s0RjtVWrrOpJ/Q8C1Lftco3JfCdhxvwMw+zOijMm1dC14AMt2P0s9xk8/Dr4
	 06DD4RFJy0GlS5Uja0p1KPna8X0c+IBfbUB/xJQsTSdeaEp4lj6qa+n8kIJLKC6d2AsNp
	 IWOiihTzL9D6i1PhIeZxIqDOVjP4q/sAXmjJokmATGGvFZHYo0mipGW5qh4jOpXijInjm
	 B9eqDhnpuNPIOsH3LT0vkPDJAGu+XkpIP5gWcoLzjJKaWuzKinlPSC85q7IP52AiMpoHO
	 d0ZFd8ZY2Z56AxS5QZLu0F6IzkRbuQ8KfevXZO23EdV6EWvRAUK9bg0Can11Spa8cOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810181;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z1YjHqCnDrqzC5UDV77w68M4GZ3dxzkx4Zu595783Ys=;
	b=s8vqbmUkagVfkbcDaBynw9O60xmqUGXpAaRQCNJ0kBzoVU7o4mOq0f4vNmcGtECjFp9w
	 Yn1lvJH2vjiqHNSvymcRmvycbwEK6hzonYzy3zgDrcv3d1j8vZSbuXonS8h7c9GcL76fp
	 Yp9rF+sCKiXoBFtXD0BbkiUzSbHHGjjHbv2yEImgFALlwH+1/HS6Bod1rKHTsSAySducr
	 01RWF6QnnoWLoVTngl34cxiqTzQV6xSnS/ZiDUgPJf2QSS1dCibbWPcGgMXmlHnZcCK34
	 3WPzACLqqfYfiDVyXjKntSYC+5i9+/fLd710QkFskrmf1D4mSqIG20hUF4mpvEzxVwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=FR9Tefmh;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E3A606A31F
	for <linux-watchdog@vger.kernel.org>; Fri,  1 Jan 2027 13:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=FR9Tefmh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798810177; x=1799069377;
	bh=Z1YjHqCnDrqzC5UDV77w68M4GZ3dxzkx4Zu595783Ys=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FR9TefmhRmLTIky27plrScOtoPiTYvZBtyf4SO5aQ2J+bhNbH88Bd2NIFykz+z5EE
	 bg4h+RI52cfFHubT0SnXWtb2+Fwj3MYhzEhFosWr7jLZD1cHoA3VygAKHtMFDVCDx6
	 njoHQ3GaQJj4zfIKTyJ2I8T5XdKORa3T94KMrChVSVJygMThSN06cXb88F/XBCfjni
	 ug9WdXbQiTGpeYOqWdIyn4e8YMN+hd0Vi8IGkRqfcIJcnlRNtID0+nQVFW54fjtrqy
	 uArLxMMRxIbTVqrDffBqto/M2WPdiWpgDx6KTP0wLo9/4O7m9JTAWNC2fGmDP9B2Zu
	 Jz2WGRDI8hCZA==
Date: Fri, 01 Jan 2027 13:29:32 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 5/7] watchdog: mediatek: Add MT6877 support
Message-ID: <n3ZjZVwia6HTCauc14Kxw3d0KOssz0H0xIEPkzgi-wUTdgqG0g96F-gUCy16QONYb7Hco_7w1Fq3Byb7bMYBBVBVJFXXKO_GEuW_GavmFqA=@protonmail.com>
In-Reply-To: <20261231-mt6877-initial-v1-5-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi> <20261231-mt6877-initial-v1-5-f92ca163cf21@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 3a9eb065d90ae96318821684833ad824445020b6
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

On Friday, January 1st, 2027 at 2:58 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> On MT6877 the connectivity reset is at offset 0x200, bit 12, and
> the GPU reset is at offset 0x208, bit 2. A table of bit numbers
> relative to WDT_SWSYSRST cannot describe both registers.
>=20
> Allow a reset ID to select a register, bit and settling time. Keep
> a pointer to the SoC data instead of copying each reset field into
> the device. Preserve the existing single-register paths.
>=20
> Replace the high byte with the write key on each banked update.
> Flush the GPU write before waiting 10 us after each edge, as required
> by the vendor GPU reset sequence.
>=20
> Link: https://github.com/HelloVolla/android_kernel_modules_volla_mt6877/b=
lob/27187a69f78f08421d3d1c65e5f1ec24b6ec4fd5/connectivity/conninfra/conn_dr=
v/connv2/platform/mt6877/include/mt6877_consys_reg_offset.h#L56-L57
> Link: https://github.com/HelloVolla/android_kernel_modules_volla_mt6877/b=
lob/27187a69f78f08421d3d1c65e5f1ec24b6ec4fd5/connectivity/conninfra/conn_dr=
v/connv2/platform/mt6877/mt6877_pos.c#L1478-L1484
> Link: https://github.com/xiaomi-mediatek-devs/android_kernel_xiaomi_mt687=
7/blob/e01b96d7bb9312eb87f88d0fba118c26a0fc3484/drivers/gpu/mediatek/gpufre=
q/v1/mt6877/mtk_gpufreq_plat.c#L3880-L3894
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  drivers/watchdog/mtk_wdt.c | 73 +++++++++++++++++++++++++++-----------
>  1 file changed, 52 insertions(+), 21 deletions(-)
>=20
> diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
> index 45d56e8b5ef0..191e6a4df9a8 100644
> --- a/drivers/watchdog/mtk_wdt.c
> +++ b/drivers/watchdog/mtk_wdt.c
> @@ -14,6 +14,7 @@
>  #include <dt-bindings/reset/mediatek,mt6768-wdt.h>
>  #include <dt-bindings/reset/mediatek,mt6795-resets.h>
>  #include <dt-bindings/reset/mediatek,mt6797-wdt.h>
> +#include <dt-bindings/reset/mediatek,mt6877-wdt.h>
>  #include <dt-bindings/reset/mediatek,mt8167-wdt.h>
>  #include <dt-bindings/reset/mt7986-resets.h>
>  #include <dt-bindings/reset/mt8183-resets.h>
> @@ -63,6 +64,7 @@
>  #define WDT_SWRST_KEY=09=090x1209
>=20
>  #define WDT_SWSYSRST=09=090x18U
> +#define WDT_SWSYS_RST_KEY_MASK=09GENMASK(31, 24)
>  #define WDT_SWSYS_RST_KEY=090x88000000
>=20
>  #define WDT_SWSYSRST_EN=09=090xfc
> @@ -85,13 +87,18 @@ struct mtk_wdt_dev {
>  =09struct reset_controller_dev rcdev;
>  =09bool disable_wdt_extrst;
>  =09bool reset_by_toprgu;
> -=09bool has_swsysrst_en;
> -=09const u8 *toprgu_sw_rst_tb;
> -=09int toprgu_sw_rst_num;
> +=09const struct mtk_wdt_data *soc;
> +};
> +
> +struct mtk_wdt_reset {
> +=09u16 reg;
> +=09u8 bit;
> +=09u8 delay_us;

This belongs in the consumer driver.

>  };
>=20
>  struct mtk_wdt_data {
>  =09const u8 *toprgu_sw_rst_tb;
> +=09const struct mtk_wdt_reset *reset_map;
>  =09const int toprgu_sw_rst_num;
>  =09const bool has_swsysrst_en;
>  };
> @@ -157,6 +164,16 @@ static const struct mtk_wdt_data mt6797_data =3D {
>  =09.toprgu_sw_rst_num =3D ARRAY_SIZE(mt6797_toprgu_sw_rst_tb),
>  };
>=20
> +static const struct mtk_wdt_reset mt6877_resets[] =3D {
> +=09[MT6877_TOPRGU_CONN_RST] =3D { .reg =3D 0x200, .bit =3D 12 },
> +=09[MT6877_TOPRGU_MFG_RST] =3D { .reg =3D 0x208, .bit =3D 2, .delay_us =
=3D 10 },
> +};

Perhaps take a look at infracfg or mmsys reset mapping? It looks better
than this implementation.

> +static const struct mtk_wdt_data mt6877_data =3D {
> +=09.reset_map =3D mt6877_resets,
> +=09.toprgu_sw_rst_num =3D ARRAY_SIZE(mt6877_resets),
> +};
> +
>  static const struct mtk_wdt_data mt7629_data =3D {
>  =09.toprgu_sw_rst_num =3D MT7629_TOPRGU_SW_RST_NUM,
>  };
> @@ -242,34 +259,49 @@ static void toprgu_reset_sw_en_unlocked(struct mtk_=
wdt_dev *data,
>  static int toprgu_reset_update(struct reset_controller_dev *rcdev,
>  =09=09=09       unsigned long id, bool assert)
>  {
> -=09unsigned int tmp;
> +=09struct mtk_wdt_dev *data =3D container_of(rcdev, struct mtk_wdt_dev, =
rcdev);
> +=09const struct mtk_wdt_data *soc =3D data->soc;
> +=09unsigned int reg =3D WDT_SWSYSRST;
> +=09unsigned int delay_us =3D 0;
>  =09unsigned long flags;
> -=09struct mtk_wdt_dev *data =3D
> -=09=09 container_of(rcdev, struct mtk_wdt_dev, rcdev);
> -
> -=09if (data->toprgu_sw_rst_tb) {
> -=09=09if (id >=3D data->toprgu_sw_rst_num) {
> -=09=09=09dev_err(rcdev->dev, "Invalid reset ID: %lu (>=3D%u)\n",
> -=09=09=09=09id, data->toprgu_sw_rst_num);
> -=09=09=09return -EINVAL;
> -=09=09}
> -=09=09id =3D data->toprgu_sw_rst_tb[id];
> +=09u32 tmp;
> +
> +=09if ((soc->reset_map || soc->toprgu_sw_rst_tb) &&
> +=09    id >=3D soc->toprgu_sw_rst_num)
> +=09=09return -EINVAL;
> +
> +=09if (soc->reset_map) {
> +=09=09const struct mtk_wdt_reset *rst =3D &soc->reset_map[id];
> +
> +=09=09reg =3D rst->reg;
> +=09=09delay_us =3D rst->delay_us;
> +=09=09id =3D rst->bit;
> +=09} else if (soc->toprgu_sw_rst_tb) {
> +=09=09id =3D soc->toprgu_sw_rst_tb[id];
>  =09}
>=20
>  =09spin_lock_irqsave(&data->lock, flags);
>=20
> -=09if (assert && data->has_swsysrst_en)
> +=09if (assert && soc->has_swsysrst_en)
>  =09=09toprgu_reset_sw_en_unlocked(data, id, true);
>=20
> -=09tmp =3D readl(data->wdt_base + WDT_SWSYSRST);
> +=09tmp =3D readl(data->wdt_base + reg);
> +=09if (soc->reset_map)
> +=09=09tmp &=3D ~WDT_SWSYS_RST_KEY_MASK;
>  =09if (assert)
>  =09=09tmp |=3D BIT(id);
>  =09else
>  =09=09tmp &=3D ~BIT(id);
>  =09tmp |=3D WDT_SWSYS_RST_KEY;
> -=09writel(tmp, data->wdt_base + WDT_SWSYSRST);
> +=09writel(tmp, data->wdt_base + reg);
> +
> +=09if (delay_us) {
> +=09=09/* Flush the write before timing the reset edge. */
> +=09=09readl(data->wdt_base + reg);
> +=09=09udelay(delay_us);
> +=09}
>=20
> -=09if (!assert && data->has_swsysrst_en)
> +=09if (!assert && soc->has_swsysrst_en)
>  =09=09toprgu_reset_sw_en_unlocked(data, id, false);
>=20
>  =09spin_unlock_irqrestore(&data->lock, flags);
> @@ -599,9 +631,7 @@ static int mtk_wdt_probe(struct platform_device *pdev=
)
>=20
>  =09wdt_data =3D of_device_get_match_data(dev);
>  =09if (wdt_data) {
> -=09=09mtk_wdt->toprgu_sw_rst_num =3D wdt_data->toprgu_sw_rst_num;
> -=09=09mtk_wdt->toprgu_sw_rst_tb =3D wdt_data->toprgu_sw_rst_tb;
> -=09=09mtk_wdt->has_swsysrst_en =3D wdt_data->has_swsysrst_en;
> +=09=09mtk_wdt->soc =3D wdt_data;
>=20
>  =09=09err =3D toprgu_register_reset_controller(pdev,
>  =09=09=09=09=09=09       wdt_data->toprgu_sw_rst_num);
> @@ -657,6 +687,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] =3D=
 {
>  =09{ .compatible =3D "mediatek,mt6795-wdt", .data =3D &mt6795_data },
>  =09{ .compatible =3D "mediatek,mt6797-wdt", .data =3D &mt6797_data },
>  =09{ .compatible =3D "mediatek,mt6833-wdt" },
> +=09{ .compatible =3D "mediatek,mt6877-wdt", .data =3D &mt6877_data },

Note that this will conflict with the other platform series you've sent.

Best regards,
Roman
