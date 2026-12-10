Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796874353;
	b=z3GTsdJKJEr3QcN1rBuXZHzO515FrCEM6V7+jsaR8QVeiiagPfKTwqozetLW6V2O1U5y
	 teQ1p9MYoieT94GPveB02y+TmZmnI289jrH7Z/1Q3S+hNmeySND9pYMEx0mY2YbieCqes
	 yWC2EHPi+8cpASnS/SkYuPCpheo6J/hJ33pFjWZjZa9pzKXcNvrrtBpwBJaRVRrYzHSET
	 mgR9HS/30AWFmfXBTukSIjNIHU3r+ggNN9m4ZAKtA45cyAfnbO9owwC6qTAC8sYEYgnUD
	 KEcAw2Npe05aosH1wjVOk7W/AHfS9bFMPp30TowpspG9+ptxVHn+sugmQThoEyV3v/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=o70ty1lS+ShH4H4XNpzPNLRhjRrXY8xA+hTDpOKvQKw=;
	b=K+7/DxFUdvYtL1X7GMjuG6BNy2SnLkFnzt3/8UjFduCf4bIaZig1gE35PRIgmd/OCcxV
	 6KnQxkarNLd+Ov6FH4ZNGMZOfWzr8I8mJ/yNO5S+1g/Kuw6EUfx/Xaxq2vwF+IELelyZQ
	 L+kqlewQy++uULt3VkXUlYzoBjpVQHSfamxcqMN8iRD7RReraRGwIjkMdcB0txV+4zCKW
	 7ZB/Ul3JJ9vRYDoWLfqjq2cbgsaGhu78wkGtKmWZw30p9XT6v/hZECZVR+H857qB4VTYW
	 /0tb2AbDPvopdD+IxTeuiKyslDH78zcdr/TpqHXOEFlWu28KYDRJDlx4Rz6ommWSZ/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAwCDGDX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA413606A31D
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 03:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA413606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAwCDGDX
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so2072683a12.0
        for <linux-watchdog@vger.kernel.org>; Wed, 09 Dec 2026 19:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796874351; cv=none;
        d=google.com; s=arc-20260327;
        b=JmxqYUEL6OSC6AIQeJdcMxqidKUFNUNaceRWhuvLAEaD1CrS8X2x6/mLfNkWU1v3Ed
         0DLwWczivwNJ9fxsBsCAYVySnQTltyR0EsrP0b7+yPCLBy9sFIujMUJogpXt6Ho2+Zwc
         Y3veTQ5pqu9yDwOePr/ivlo/roq+uv/LZ863Ca33zcw8p/SPoOtMwok4k+NSFw8i1Vxj
         qfdTd8ZQIE3oMtggKLmErNdVgj3Mjpxq53bEbrPSiuG3TVnvGwgBz5dIn0YWK3U9tMxK
         E5nVldZfs/3HSeuGFvs2/YfvN5JKpYcN0zkuKmeFNdna9vBkXR6/6x+RpiSIBMVai2CE
         l5AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o70ty1lS+ShH4H4XNpzPNLRhjRrXY8xA+hTDpOKvQKw=;
        fh=zt2hjtFWVrBSbexOnXx/digRN2O0tNSOK4/ceCsrIlE=;
        b=eRKx5ivemufZ/eH1Qvi2wqYX2S0YQOKt7W9F/vahCb95lW4af+sZw97awzUYKsPUSx
         TxsSX4E8oIWGMJmS8LyM58cClRchI15b6eY1wWD5D+O1yAJp9l6ndo2FiU8UjToWtWlX
         W0Ts6HmPwRLj81friWzFLtWj3NdXgSdNsWrrKqwvG9dA7UtD1Qdte4uLsSvij0obK/g3
         l3kHuXcv99At5kYX7/1acC91P4lkx7gNY4P8JdpfzuzR4rpAJdvjmGzNLLX6A7rb9gMv
         //q9cCRMYMVuHVDcjkg6QTj/+urS9y09+oNvLWKBMjczgOpJjSrOBAjH03qHyKc6hVpz
         F1oA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874351; x=1797479151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o70ty1lS+ShH4H4XNpzPNLRhjRrXY8xA+hTDpOKvQKw=;
        b=xAwCDGDXN9tpgi3/ZcQrj0w5JnZtqunkDsXQre7ryGhbEiEAR8dcGMq4TzbKE7xp/Q
         Rn/FK/6FT8QCGRXSWDTIiM5KI4WI3DWnbUvEO4SLGKfK9ZVoEhG8MBFzyvid+5Ab4/fy
         h0KXAITTfRXvdV3xXRQosv2xgwrU7JK1VL1FzOpNLIPzjdXGqW2V66QjkR0YyFKa8CET
         S1t1qZFR3/0JyLeoN8fnqVk6T43oYqQ5Fq8amJrVzVBe6q0StYIXcC1zWpmBgAR+IL1Y
         j3D7NY84Go5GD9igmVzHXDIDl8+frJVoeurzBbXbtdP3JnQDkupV4CFOqagRVlLHpNxk
         Quig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874351; x=1797479151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o70ty1lS+ShH4H4XNpzPNLRhjRrXY8xA+hTDpOKvQKw=;
        b=eCvtNXFV0wJcQU1HlQkfDfld181jQcE/hLjSI6lxrTFL3EQqNuQL/kheVvhdo5L09f
         qAmDHZjLOU/Dwh3jh3DCQdauFiSUrKT969fiEvW9tbNqJfQKxTuAEGXo+A1QUVkDt1Jw
         HbL6JWyx6Fg/1sPGvnHy/Dz3X8paCQThuNpnUaQ/6FqCWLwVtUzUMnA8olNJBs898S3P
         LK+/RD0afPG1/XaviiPyJY6gQssgYP0UaXJdtAg0hLMA5dXqgwUvO/X7cnEROX3G2tZB
         ToHPyBJYrI3L/4JBVFWyZvFVH6L6JE2yFWiKPYYiu1bY51ZW04CF9aL/LBof9l4POQi/
         5uuA==
X-Gm-Message-State: AB4q+uEULHmii156xgqu4b9Dl1tS6kxqHCPaecehzAbVbfd0kQDgh9pm
	lG7RgdO+rz90SH1/7jBgPz7tkSrD5w4opO/qXcGdHumZC3gCab9QoermcPQm0t/Tf7S4JBD8/PE
	28WEae48NGj2kR6qO3Joo0fkBHrnPsw0=
X-Gm-Gg: AZFdTZfGX1oWn4IQjDqLA1d5wU2HjZW5iFHnREIZpRSiKHDZ92BGTEK4lGEKC/HwgpN
	PBNB5NL52ErSwjrJfJRZ+JW7evtXTBGUQxqluwFkbsTcqQqPmwoWwGDvzZfUKRmicbmCi4EDWo0
	chAhxAEY3pCzsIeMfW7GRaxUAsKovQyQyaqpCcuISnH2MUnXTJ6ssRoatyjOMS/XiefeQV+I554
	i4CqoGrXPh1bw+rujhal0NkuqhGldX2F3thgDAdEnte5wuCqp59l9joj4PaXjgU2o5f5pwlnsU6
	YliTManjJmLlc737fsNjwiCELNuc+lPJfwgDTEg/HT5Ufv0B8/rk0s2fdw0Tli2HrO1mOptHqFY
	EzEswtWsth+jClpk3bKR9m1TJo4L2YD/ccpO9c3T2xbx/6e4LfCRUPHOBC5BIHnpjG73oCmPGGC
	OK19PFuWahv6fTK0IjA6DJmwRQMbkIBz728Ri55Cy1uNEFZOvJoxf1lr/YS/U9p82Bl6/fW/Ooq
	MkKNaivJfR7QTV9O3dSDjQ9c3UDmGVCFEMIrpx0H1pLvjS87w==
X-Received: by 2002:a05:6402:1e89:b0:6b8:85f7:ed7 with SMTP id
 4fb4d7f45d1cf-6be65e35a6amr2252225a12.9.1796874350952; Wed, 09 Dec 2026
 19:45:50 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210032653.175241-1-rosenp@gmail.com> <20261210032653.175241-2-rosenp@gmail.com>
 <sashiko-outbox-260097@kernel.org>
In-Reply-To: <sashiko-outbox-260097@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 9 Dec 2026 19:45:38 -0800
X-Gm-Features: Aa3M54rMnid1sx5VKK1PEqwVO2wvmfqy9-DvHjj7hhnw_AGGDgRXVs4byXIJsXU
Message-ID: <CAKxU2N_aKCHwAOfuTMuVOov+jJVzV2t5eMcmHDeH57zbdLrN0g@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] watchdog: ath79_wdt: select OF and COMPILE_TEST
To: sashiko-reviews@lists.linux.dev
Cc: linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:39=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] watchdog: ath79_wdt: commit subject says select instead of
>   depends on
> --
>
> commit a3df68c0fa79afd95625e5afc7ef9be135ba21e7
> Author: Rosen Penev <rosenp@gmail.com>
>
> watchdog: ath79_wdt: select OF and COMPILE_TEST
>
> This commit makes ATH79_WDT depend on OF, enables COMPILE_TEST on all
> platforms instead of only ARM, and removes the CONFIG_OF guards from
> ath79_wdt.c.
>
> > watchdog: ath79_wdt: select OF and COMPILE_TEST
>
> [Severity: Low]
> Should the subject say "depend on" instead of "select"?  The Kconfig
> change uses "depends on OF" and "depends on ATH79 || COMPILE_TEST" rather
> than "select", which has the opposite Kconfig semantics and contradicts
> the commit body.
Ugh yes it should.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032653.17=
5241-1-rosenp@gmail.com?part=3D1
