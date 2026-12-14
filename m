Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230401;
	b=uZlvU3pvzqyr5gCq66g6BWZU+UjYvhoaUtP4hpS+1ZtxxBHPlbTmEiDY22fDTEpygivK
	 N+Lyu5EX4VKJqyEQloCk0ZMOWEXoeCkclbvq69SGnEFWQoMGW1qg5dZUpZI3bIoH61x2K
	 RuWLKqgwotBFb2GnRIcet6Q3oRCgpNueeG7UQAuxbNn6KUMPRzKw0ARNXApn1WmXxoM3g
	 ZDKU6evjLJz5jRljjXRL7d+wRqIpk75IUmVdIPhVyvrLQQrDnJ0Ngt2WUwcjLdOHEUttK
	 PzVH9bdeMC6/XMGhqnZVOAhPy8MClJOHYTzg+Hv/zvWT0+olc8LJnDEEi4fxPaFhCqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230401;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MbhXlylJAR/kCx5sb+bLiZF/1vq5i7O0a6ua8LEw2tU=;
	b=tLEOOOIj4W8DxWT47Ai9O3eUQdcSN8swFX7Mf+S+SdJNJuuojWz+SmMJkGimUnIefrTb
	 Vrg/t+GcF6zuUtX0gXno9D+FcZ/2Ma2tGaYuOXaC9BPA8TAlvXHCxfAmcxuXbZS1fug6A
	 TkimGG0prqvfMdcTsO7oCAOpWn37juM2zRnKGTrTCmS9Q4z6RhZ4YJrYobDRbFCcGLAR+
	 zOE9zBfKkNgCLXeRrRULB5YBrffdqTOHi6XTqHLjZH9DdirLe70wVDwlR4jHbHBEeHMyZ
	 6bqhla3uEu7bV1hyS6m8VHucgQn2zZHd4eAEJU2bxOOBspw6NmcDkaU9MODplnXfMMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzqFZD0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18B7606A687
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 06:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzqFZD0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34FE11F01563;
	Mon, 14 Dec 2026 06:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230400;
	bh=MbhXlylJAR/kCx5sb+bLiZF/1vq5i7O0a6ua8LEw2tU=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=kzqFZD0JYv67JPA37zoq4t0flFOb4kCWum91Xhp3j990b1MTfRTf4auR2JKQaS9la
	 AGEcd8AXsFwik0pswRXntxcUx/Yn7/Xdm/C7/cPReJAYbaWb0QMSeuV9isMpoIhIlf
	 SGgnb0ozguU0Pgw9oIViyUVWFHBPi9n2CTwOqE2ydRhhht7P7NGz+pTJ79jm0z5ve/
	 PCxNLWCJ39B0qR7dQi7qJfdvVh8wWFt48Qv/LN8fWRQMJWU2qE9wlUGRRtZYLZYPG/
	 Dtol1cl8GArY68+ESJ37SuNZsBlaOQFMi7oln0oLVlAgLGHS8GtoodfllkeOSC5Swk
	 q1HLnNalVIEkw==
Message-ID: <d5850519-0d70-4482-8295-e5a14c1373eb@kernel.org>
Date: Mon, 14 Dec 2026 15:39:57 +0900
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH next] ahci: Fix ahci_led_show() to actually return the
 status of all the leds
To: David Laight <david.laight.linux@gmail.com>,
 Niklas Cassel <cassel@kernel.org>, linux-ide@vger.kernel.org
References: <20261213113437.1425558-1-david.laight.linux@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261213113437.1425558-1-david.laight.linux@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 20:34, David Laight wrote:
> The code loops through the links and calls printf() for each.
> The return value is the total number of bytes written by all the printf()
> but they all write to the start of the buffer.
> Replace the printf() with sysfs_emit_at() so the full output is generated.
> 
> If the output buffer isn't zeroed (I think it is in current kernels)
> then the read may leak random kernel memory following the first '\0'.

sysfs emit handles that.

> 
> This has been broken since the code was added in 2008.
> Clearly unused! The output isn't even that useful, with multiple 'links'
> (whatever they are) you need the link number as well as the led value.
> Compare with the led_store() code which extracts the link number
> from high bites of the value (why isn't it "link:value" ??).

This is not describing anything related to the fix. So I will drop this when I
apply.

I will also address Sashiko comments about this commit message. No need to resend.

Thanks.

-- 
Damien Le Moal
Western Digital Research
