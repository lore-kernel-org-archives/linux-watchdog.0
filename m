Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797120872;
	b=KvBdYICvssRvKI/u7epo6/b+Jg9avpZzHRnGrHtnffte5i2W/ecCDffQJQam9VJqYcMM
	 nl79en4+x5Or02xf5TtE3dH9MinlTEAsqH2EAda3JnlIMZ+IeRSfIj64jBczAV+b2un62
	 m03rI5DRbGMd2pzNvMxyJ9lRtDITPsm2ocJ4tPgMVT57zj7suolJHGHytWL+rTn1NHQPZ
	 2jGWJZz1cXpWmLedRu8sKxH1BcwDfOyheMkX/D8sv0s3c703gmg3xhKZoekk3GBFwVqH/
	 0zEqO6CuyahDr5zRK74b36B9oZIMuI35uW3HO0xXKEHz4JQ5c1pPkGjFOHQTmexNLdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jg2DXeExyTjxKh2CZvzBfUvDcG+bUlAXqc+mHREnOUg=;
	b=CfxAT1/kIiGjvFDAOUSSpF9aF/SIuj4xwSHQhaD/CGoufzwTeVy9BhpK5UXIoz2uCyfL
	 PEHgSuTbOZJJoT35kKbtgkBHKf2MtwoihWuKjN1bdLi5rlxzzi9Y16LJVl+tBpMOkuGxB
	 THG0+HkAGF2FAKRD18hM+t4T75bXMwr06aSn2BYSvXqzmRoaSwheLHQaY4i4lD3vpnfrR
	 NV6t6vDiWMWeEo/UBEj/bE7dbuFYWujBod1kWuhbDzgCeoYJql9nV0JttZ+i115mJ5tYx
	 3K3Fj60qicORi4GZhEEGONMlml6dwua9dzswYXGeuXwVQG3npcWCIgnPmAF6rQ/YxNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clnLyZXx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5744606A31D
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 00:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5744606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clnLyZXx
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2280844a12.3
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 16:14:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120870; cv=none;
        d=google.com; s=arc-20260327;
        b=o46bLYGWlvHwD6vxJy2aAWhZC+J56lcDvb/J9NK3pi8YlJAGYvrZOegH7edvu6b+Il
         PbonxY8PcIOYCYrFKn2bKpsje2aHEt2W8VEld+dvmbpdkSRnRVzGTTKpMqO6IMf4raaz
         KsnLw/0ZsdHJaHR+3ZFMhHCbHumPcgQeNxxIGH+hUJ+NhxlFEfOPy3FuW9gTEb4NVrZA
         4IN7Mw7hLd1Tlh8i8T/H0gchnn7I2blzFBbrDgM23U3Lfn9ZbqWOMCL7sim7i9zlr3HN
         XxVu1esfowuwfrvWknfhhqeNj8MTRJxkxGtp/mhHrFazcST/KvetyHR19s8RTOYeoYuf
         J74g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jg2DXeExyTjxKh2CZvzBfUvDcG+bUlAXqc+mHREnOUg=;
        fh=zt2hjtFWVrBSbexOnXx/digRN2O0tNSOK4/ceCsrIlE=;
        b=Al1mRgRXs9JZa6TpdOU+n2v+owDkkH+Iy00Se3p/i9/FOJxURWAitGJpbUWv1R2hX4
         JdZuHMA8gB3RFMMzzIcaCjqN2q8KDoRzsV3LXwCxzODrv2EJ5EkIVxFWd+FCx/XwF9km
         kj261x1vBOLoKFsbFyNaIlQcoBrkffl9qtLxHjwlDjB5gCin4xYM6W5qmBGzlwSNmL4/
         nBD2NeMSP0ytNvQ3+DzU7E7JXb/ml8Aw2ga+ZJ59llFCW8kqKIBQxK4hZ4GK45sc5Rhw
         AUXRvFx6ftMN1rMm8wfqp7i4hJOAbz527ePn1AgdKVnpbmLG+yoV8kP9GU20eSoc7GO9
         a5fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120870; x=1797725670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jg2DXeExyTjxKh2CZvzBfUvDcG+bUlAXqc+mHREnOUg=;
        b=clnLyZXxuF316s0SxDjI1zeFM18RN328RHKoTbbPQqlwNKfTa1X22Qlfh2Ba3dkVnh
         VRSSRrKBzBfkTz4hEQhYKPEwaEGVX71vZmINaosFu2I56kGVmGb4SZiF0NtgSOe15JPF
         flY0JWoagdZR5h7ZcRs3dpuxtPR7w7mRz1/bDogDWynCGIlHcucxCwSWI9AFBpR2ejqn
         w+yPZNzjLAcx6zwr4Lb3gc1YhBOu1X5FMYL+X62Y5E1Z3oDW8t/4Ra4ETBCpuB8TG+P7
         MbaUfBpXkD3gkPsX+moSzfG34dSK+YiwbmwXRqU38mWK+cVrRIj/qJViW7afEQUcHSSN
         cwRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120870; x=1797725670;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jg2DXeExyTjxKh2CZvzBfUvDcG+bUlAXqc+mHREnOUg=;
        b=o0lkzXHnj7dVPsJRqgM606vf1UBB25ThEUp92gKKrJTCSnlT9vGq6Bf1wfB/EbhUP2
         Aw3yYgyKqbJbJqj3m5562KXoAuERPJmorhZe/I0h4TZ/6uOg9Ywtzu4A0plmjMdMBvXb
         LwKiv8lU5HIVKUVq3HXb2CAlp3kPxG7NtRCShPHbedSULhh5wp9rxxn8+GvQfEzNJjAi
         5qBjpusFIizpi9AqSlfjsoUonD8uXeTpyVeeksY+NjwAdsxfNjdNOgVKhBDbRnisX0+N
         afAfIfSil5+6kODfoqJ7JolCZwl0h9Bl0k6U4chU2U3NWAhfQFalIeCnQLP3MM4Y2WGC
         X6mQ==
X-Gm-Message-State: AB4q+uGxxv29vT4DPR9gLDFPfGfrbJg5LTUZaMrz1hd851OPkhsvtzX2
	GTPwsjRn56SR2dudQhEZHwiXmRPUQu9KR6mGPKelumniT+Tj3VnSMCl5BjWe2ajeDpCoMB3QPRt
	3JPb0QqrM7kWHHFHXVYwin4ag74qyTtU=
X-Gm-Gg: AZFdTZdES8Hp7ptGpSZwbHJPIb8cShRxy4+Krpz0N+OuFLu20PZRVASLaUYiBPVzven
	0dQ2OUSU4JupugIqV+9IBIdySJwcFWw4l1n55r4ou96GIMpyFPHJnYs9Do27WdNYI1Eg0Hyv4pW
	x8IlROJxOMajLiyUGePJq8K0FQvELrHCTbiOdXw90fQnmi8M5HoTugDZpqGMJpDwfpWkLBeOVJM
	NX0YZGHrCSBo3F92fzFebBoTYcuy7XpDBaZh+A8/EBqQInYQ2FVXFk+iP1+pqlc0T7H4v1HFMDO
	5MEfWf9yQirpKHUT67mv4HhT5A4ZEJ1J8FNcnqyY5zCkuTr1R/mz1O89wkoca5hVBm2jioBky4Z
	wRqUaK87hSYZ6q66cWD8V7RRLGGywJS8BOwggyDCu4XUGha20swmAkTq8AnAqvagUWSDXiVx92s
	ZLpJ54j8kieMgC6M7/8I7xX6m82jCkxlhBsZd7cTu2IeDm8jNxKrZE58InWNGt2wSEUkbVeIJgN
	YYt0mC5jupdm6fkOmDF7QgZUOvSHUJw0ssfuqyew7NuT3Xz7L7EF6bAKrtAN7rlyJksYXbfGr75
	tG9E0KBI0DrHJ9ZXS1Q+BPiy+q1sSgHI
X-Received: by 2002:a05:6402:1d4e:b0:6bb:3e3f:52ec with SMTP id
 4fb4d7f45d1cf-6c3c59f7756mr914444a12.22.1797120869823; Sat, 12 Dec 2026
 16:14:29 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212233710.415874-1-rosenp@gmail.com> <20261212233710.415874-5-rosenp@gmail.com>
 <sashiko-outbox-266125@kernel.org>
In-Reply-To: <sashiko-outbox-266125@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Sat, 12 Dec 2026 16:14:18 -0800
X-Gm-Features: Aa3M54o1ebFmpxgv1m6rxWytc9d0kS1QVn51tbk9nncUdMnSLE1avx70QR25xfY
Message-ID: <CAKxU2N82QoWn74UN9pzKDZU0efGF9ac4bm2Ncan2hBmBTmb4KA@mail.gmail.com>
Subject: Re: [PATCH v6 4/6] watchdog: booke_wdt: wait for the other CPUs to
 update the watchdog
To: sashiko-reviews@lists.linux.dev
Cc: linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 3:44=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] watchdog: booke_wdt: missing Fixes trailers for non-waiting
>   on_each_cpu()
> --
>
> commit d592d6800c8d91ed16b99bde557484d4047a48a9
> Author: Rosen Penev <rosenp@gmail.com>
>
> > watchdog: booke_wdt: wait for the other CPUs to update the watchdog
> >
> > The driver sets up, pings and stops the watchdog on all CPUs with
> > on_each_cpu(), but does not wait for the other CPUs. When the module is
> > unloaded, it can be freed while another CPU has yet to run the function
> > that stops the watchdog there, and start, stop and timeout changes can
> > return before every CPU has them.
> >
> > All callers can sleep, so wait for all CPUs.
> >
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
>
> [Severity: Low]
> This fixes a module-unload use-after-free and incomplete cross-CPU watchd=
og
> updates from non-waiting on_each_cpu() calls.  Should this include Fixes:
> tags for the commits that introduced them?
>
>   Fixes: f172ddc61ad7 ("[WATCHDOG] Fix booke_wdt.c on MPC85xx SMP system'=
s")
>   Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be c=
ompiled as a module")
>   Fixes: 6ae98ed186cb ("watchdog: Propagate Book E WDT period changes to =
all cores")
Should I resend just for this?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212233710.41=
5874-1-rosenp@gmail.com?part=3D4
