Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778830;
	b=EjVhogyMSJmJpybccQx5Z7qSExJ+Kp86AASuy7Nksd3iQK5LNCazHeNMRXzDkXhTCp9x
	 f+mvHmwU1ZSzvPe9zUudnGaRYNhS/J6IyMIHImLNSSx9zTRo/q/UziSuXO0STtD8e6shT
	 oXVveUaRrKxflvPVshtoTPj5k7LX4eWy0Rb8uJyQRQsG67WgQDNL8AybjhJP6lReXjgYL
	 dBnpnNxgLaESpF7GO8Yjy7VWpYiyhYf94gt7VhcOF7kbZ6o+n1uXw+Jm4Gbfe2vB6eSk5
	 dK4AzToKvR9Ksj4K1Gtz9A5fiEgmuoqppI82kdDL8BTs/r+4oLgvmu5KmaqEeAPSXLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OMmnT7herX69O33K5tKy6gwAWCf8V5RRkLM3ssMGFBo=;
	b=C0AvKEvNwZE1MBMWRC3eTkuVJLcrZsL7lEuipU+u3RmqvJs0wqy6/TCFbYtxhbKy8N56
	 ReV2STm900OdkmALf1q+bl79b06ycpPWr1Ch6/doJVnYW+qvZAsszCCOmHxTGxkpZIpZe
	 HL0r914IFnSVGtXI3a12CG4jqjueOw4N9/uWBuIi4lDNY6jitgdIxNRJsMuIzzJLX9bed
	 eba1O44p+v7NE8GsVWUaL7ixTLgPZUmhlykOI6oJiKjpi5aH66vFrIsBTPw3bstF5Kj6o
	 KsippjjHXzlDaV96fxJ71bPZY4V0MIs9TKQGQS6YkocuaTA8RRS8HtC3T/8UQfvXwKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdaViQ4F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713A5606A31D
	for <linux-watchdog@vger.kernel.org>; Wed,  9 Dec 2026 01:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdaViQ4F
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so572023a12.2
        for <linux-watchdog@vger.kernel.org>; Tue, 08 Dec 2026 17:13:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796778829; cv=none;
        d=google.com; s=arc-20260327;
        b=YOWsa20gMtuvQAVf0fQqjPCAZiL2YBnZIbfNkDbxEAquO8Y3KqagjbRCXtYSYNIoP5
         CILhK9w5R3op3lglcwi4Zaneo82os+4wQuVfvMugmsH0ObJ83lXYJb9hi/fEb5hsXw7k
         N5k7Elic/RuSv+0zimJ33zut8l8vHoHrjMfs2CJinAuAHCDsqyG92WcUbG3AWXLgwvsD
         QwnKPiPi60Vs0vctS9pE2zs90j/bTRudak8D601ct1MAWCily/WnOsCA6ImGkiyifOqw
         2EcGrmMjiuc1f8yfMZqgU+lJRnNANjJ765TI9v2r/Kg4J8ugU2sCd5D4C/Ii9+OsGyUl
         RudQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OMmnT7herX69O33K5tKy6gwAWCf8V5RRkLM3ssMGFBo=;
        fh=Ub/imUWOu/N5rJmlMErEvfxjmMPZ27mhrsEuBB+5aaU=;
        b=UuvN8yxMxRUPnfSHnSStiO9RIKQ1LA7AeKnVvxblCgcSsca94I+O8fkRZIuY9BYyIj
         9s+GVHj/9c2vkUwdaSllMmJO/6BbvxINlk478V28qKVLBfmuK6Gjdmm6eXTbd+vknqFq
         +aJRdRXeDK3ffJTEATbYNPyGCGogXbMH5B0vfXax49/jWJE3y3GA2TQxntxQGQ+5OxSs
         Z9zHzZ86OHkP+qghSEVd096MOPXwGucQS5YtsG7LvLCZ7R8osLTqWaR/5tFjrzyIT4BY
         W5i4NxxiabjomA9S/zXbse9sJQFzOr9PFevNcPNSINhyeXLigI7+RpodNo8sSRVMwBz8
         pyoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778829; x=1797383629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OMmnT7herX69O33K5tKy6gwAWCf8V5RRkLM3ssMGFBo=;
        b=zdaViQ4FkxL/gJivDJs8nDKjbPLPvd2lYSXsh7Tl9DVfeq4rPp61aH5cDI8J9p48lW
         NUXqAG3L5BZpHQ0kDalZ+uxBaKChk8O011xRB/ZGJeIVipzYESJZG5sjO+J3yWfRDisG
         QpWiF4XoJQwinTP7f1VwVwMvtb0JKEHtK9AXuH74AqPaxKBiegSj/t47oco0ZtoPT8HM
         FWqvEYcxdoiHoyGAAr2m80nvagagsgu8tQv6zWHCmUJcGZBT/ZJJBRJ4gK0L1VPuyhQ5
         BCRzI2lci3kkL4xkHt66vSK/PEtPIr5rldHXmfGemtB12L8CRrE9nURJOo4+7cGJzBKG
         2ezw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778829; x=1797383629;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OMmnT7herX69O33K5tKy6gwAWCf8V5RRkLM3ssMGFBo=;
        b=Gwkqnx/huuCRwsoQau/xQtG94Mf3IsYYOQBX1l3HV2+zZnKuT9ucAhDfdF4A1bTNhz
         bS0WvY1YskbPKCjdY7EPSFgn3RmsFp98+3lJ/8za/DWVCtzlcbjkRN10wltu94vuI9Up
         5fXi7H19DMH2lcavR995uN8KfWghumxwVdhn2MDgUuip8eI+B+PLw90uxkeIF/KKBtNF
         FKrrEhzOskk39DEITG/+5Dorf5S9cA/OVKKk1gH2+hzNZCAvp/Vgo9sxy+sE/mhPqlTd
         SJ7lc+XvPc0NTW1vX84GWld+2/F7oeB0/XRFHvvksBZJNZbWxuyJHeXQrK/tHrC3lesR
         aR/g==
X-Forwarded-Encrypted: i=1; AL+hErHmBf7FJt9/0acfZ2C0yHoc73WSmlanxgIof/hFYAna/aQLufkcBHHvrD+GGt5AH54xYNsunoeUjy8DSLLMAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdAskqy0NUKTNFk9wIzoPpZxDvtfOuAXgfMowZ7bCe71iTeSBr
	DNw9WkMe77WP8vT/2YUH7wKGNpf/ukil1aSDpg533jiFU02xGkJe5x/gxeLM9d0Iq8frksscVme
	fBc571ciS2rNLZuJ8Y1cgE3UqI5j+zOY=
X-Gm-Gg: AZFdTZe/gke2s/qazwqnaP0sf0yoyaNGaOAhhthkS62I+x7Vgfn4m4q9pBdIzs96m7K
	qqqndNS44A7F+ST8E9xYos7G3h9kEwe7oEUqKJwdezKFK8o3Ckg6J/Mc+y5WGSZn3b1VGGCzJoy
	q/t2djUokHZ5r9WDktFMZVo/3/IgMqu4E3imwVjo0C6/pOqxnKdeKw3RRnUdGh2iwp4Hm/Y6jwK
	aG9d+ZdtCMzZ7zk4vougnWsX+5wrAW7yf1PXR9RHLrs3lk3ONQAiBeQwpBAdPII/95VJ6PQAzOB
	QFt1IC1afIiVq+CjYiXZOfph86y+9cKyukz7caPGx75uh8rD/vdrz7IRv+a9XY0xc9ngFCiRSIL
	jG0uwMkvhaXVakUykbUT7/bWHG/WsPoXQH5HwOTClK53QBAAkl3x2xkN9TfE/B0AsBb4cp5W9u4
	wCJ83EIYqSuHiWXLF2iHXiIg/hRcszKbBpkTQ85y/+Qwby5g3yKBpfs8TNYHM7xHTZ2BZfejIHk
	QG17XjJxUiEBsx0K/3vlq+qQwu+D3wCeecpL3ijZEHi3w06Ew==
X-Received: by 2002:a05:6402:c4cb:20b0:6bd:e427:d703 with SMTP id
 4fb4d7f45d1cf-6be65e598d7mr336244a12.36.1796778828487; Tue, 08 Dec 2026
 17:13:48 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208233906.194386-1-rosenp@gmail.com> <fd26b6ec-f719-4bf8-a1b7-cbb4a7f56607@roeck-us.net>
In-Reply-To: <fd26b6ec-f719-4bf8-a1b7-cbb4a7f56607@roeck-us.net>
From: Rosen Penev <rosenp@gmail.com>
Date: Tue, 8 Dec 2026 17:13:35 -0800
X-Gm-Features: Aa3M54q2DQTy2tPN2CrZPallgo0EMaii2O6UExeYR5fajxUgFzw00EAW_sPYQNo
Message-ID: <CAKxU2N-Wcov8bz=DuwVhjyian4yQNiphO_O8Tki_F5T79cFUVw@mail.gmail.com>
Subject: Re: [PATCH] watchdog: ath79_wdt: don't leave a stale wdt_base after a
 failed probe
To: Guenter Roeck <linux@roeck-us.net>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Gabor Juhos <juhosg@openwrt.org>, 
	Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:42=E2=80=AFPM Guenter Roeck <linux@roeck-us.net> w=
rote:
>
> On 12/8/26 15:39, Rosen Penev wrote:
> > ath79_wdt_probe() sets wdt_base from devm_platform_ioremap_resource()
> > before getting the clock, and never clears it. When a later step fails,
> > devres unmaps the registers but wdt_base keeps pointing at them, so
> > every retry, such as after -EPROBE_DEFER from devm_clk_get_enabled(),
> > fails with -EBUSY and the watchdog is never registered. Unbinding the
> > driver leaves it set the same way, so it can't be bound again.
> >
> > Map the registers into a local variable, set wdt_base only once nothing
> > but misc_register() can fail, and clear it when misc_register() fails
> > and on remove.
> >
> > Fixes: 09f5100a592d ("watchdog: ath79_wdt: get register base from platf=
orm device's resources")
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
>
> This driver does not use the watchdog subsystem. As I have said several t=
imes
> before, I no longer accept patches for such drivers unless the submitter =
can
> show that the problem was observed on real hardware.
Would you be open to a respin of the series converting this to the
watchdog subsystem?
>
> Please provide that information; without it, this patch is a NACK.
It comes from

https://lore.kernel.org/linux-clk/20261208232309.156415-1-rosenp@gmail.com/

The watchdog driver is the only ath79 one that does not handle
-EPROBE_DEFER properly. I would like to avoid its
PROBE_FORCE_SYNCHRONOUS suggestion. I would also like to avoid making
it a part of the series just to silence Sashiko.
>
> Thanks,
> Guenter
>
