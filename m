Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619630;
	b=qr/eZkDTvr+Jc2jOgGV8sNBAmtSV59MaLqq25LG1qsMO+vh654QoJjiAlAuvc3rNHiJA
	 g2NlNLudKxNQKfIvI+jLl/uAaLOQEHsd8y1p2he41JiktpyUXlkSeS5l/HvW0deM0dp3T
	 Uzcr5jHX1qn93+Ozm9eyN5oCmPff4J21bgikOrkkgGrqNtc2GBYbEJ7AyZBbaQR0znCbM
	 GqW6OGzTkm9qMFynqoollHbJORkQn5hmRs4newkkmpL584lh1whFlICPH+Syw2Mlp+3Bj
	 kQ+CzvvScX48xMKJ8m2nnhDZgCHf/LF1STTaeqWJEamaOJmTlwdmr0Zq552VcyQHGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619630;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VQD4wrYPrfsZIAt/jcNsdMmcaKvPgR9dEQCM48+Aqp0=;
	b=y2heGDGMG9U5/VNkE22o6RnGr0T9K2eKUvkcf9aLtOBf+vXxRbf2vd6a34eyEjh0xKws
	 YfAtHHJnjJPzUHyULHgY1AV/e7Wf1zM1QBx/IhCFD7Tqjnye1YCjGQ5mzJLy7hNKSWRVw
	 EXwPfhbxG8txKh65GGV5LfLsraoMD5v8SHCwxt/wL9/P6G3aI0bCwq2KnhktTYDhYFeIy
	 AA/C1PemFThmKD6QfW85jXJtay2QG4vHVGcd3Zlyt6JB0gaJtGfrHHdLDST+Rvlu8Dr89
	 ohrYPVGfXuegxt8m3w+zO3w4ceWrgj+RkJU3r0vs8H5NGWxoVRtod10//urU2lB1WQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+qPJZLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95BD606A31F;
	Mon,  7 Dec 2026 05:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+qPJZLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3CD71F00936;
	Mon,  7 Dec 2026 05:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619630;
	bh=VQD4wrYPrfsZIAt/jcNsdMmcaKvPgR9dEQCM48+Aqp0=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=S+qPJZLXUYJn1TDrray6uXOs2AoB69wMN0irbKVLUPC/6sANnozKbvYk54GUaWbOa
	 17g5cfVddg+3CWs5zdpdNbhm/fGWAmmVHlSHqJAzB/A5Pr9BodhY32P7rJ7Tk0NEK0
	 pLpUVgMoPDbr+5wjlo5vTQcZB6ME/ek9VYA3m7jRcubRFyffSgdnU4OeUhYfWzOXZd
	 H2o8p5QrlW4wvk6U6cdwIQG88a5vkCJj2b5M7OvVblWZCLKCQguNOmJEQ2D8ViJgLW
	 eoGbaVrFB7Pd7qPwLNBjSiDNC3TJZnwffwzVZnW5jTk3PnkZvMpvJ4E0w82dxH1Nvq
	 Ma9h6xT8h34Qw==
Message-ID: <257e68b9-ef98-466b-b596-1223d81ef3ea@kernel.org>
Date: Mon, 7 Dec 2026 14:00:28 +0900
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
Subject: Re: [PATCH] dmi: dmi_get_date: Always use DMI_BIOS_DATE
To: Josh Triplett <josh@joshtriplett.org>, Niklas Cassel <cassel@kernel.org>,
 Jean Delvare <jdelvare@suse.com>, linux-ide@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <7a6590b335a729ff526503307cd14cbfb72a7b7b.1796585183.git.josh@joshtriplett.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <7a6590b335a729ff526503307cd14cbfb72a7b7b.1796585183.git.josh@joshtriplett.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 04:27, Josh Triplett wrote:
> `dmi_get_date` supports passing in a DMI field, but every caller in the
> kernel uses exclusively DMI_BIOS_DATE. Rename it to `dmi_get_bios_date`
> and drop the `field` argument.
> 
> Signed-off-by: Josh Triplett <josh@joshtriplett.org>

This could have been done also with an inline function in include/linux/dmi.h, e.g.

static inline bool dmi_get_bios_date(int *yearp, int *monthp, int *dayp)
{
	return dmi_get_date(DMI_BIOS_DATE, &year, NULL, NULL);
}

so that the more generic dmi_get_date() is preserved, in case it is needed
later. No ?

Nevertheless, if Jean is OK with the change to the dmi interface, feel free to add:

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
