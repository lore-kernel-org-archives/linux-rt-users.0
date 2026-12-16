Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444436;
	b=bDfx+Yo5R5rWfbxVkPW3T0XAPJhkw5BkSrxvLOgFGP6NLa22QP67wr9eq9CrXziuGg6/
	 FD+f3lQMC7gOcgtXAg+WV/H8j+j4hbG8cMfsGExRBpd5kJmAPECMJKF0Er4B0Q9doZCY8
	 2Q759DQ85xjyyAZReq5s4CO90LMRpRLAyh/TcuP2gWM3YmwC5JY2ZPK1P+H+rx0B7S/Jb
	 NzdAT+5vp+elsKpgdny6++pXH8cxmryn1F4jOwUAd6KKBx+xfxti4cYQAEs7udHYaJP4B
	 SP42KAHMxLjLAv6u5Q6bupr0NObkG+PDC3/gdothTUYzCr9BJ0IspG3FETx36bi/cLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nuwhDyqtZYOi9gjZvxY0IWTmPwAHoo5Si8Iy5yFQZrE=;
	b=s+IgsLVx1QeEC6RLS7/xODXat9OrMK2ahqPBd1c8vLM7Kf91FwJBeQjTQJg/GnTe1tOW
	 FnVEui7Q6H4leciwla2w/e1KJeUMPdSpl4O5VBQgNeOCHKwEykT0KoKq0GzFo592LLmRt
	 H//jd1PODBDioCafrS1EMbtcFVbHryPTKiYJDf0KrazDq+wULBW9ECuiwdmapyN37lqAq
	 5GoowuUNEYtFw6anRVNyKL/lnIzjsDhVNjZ2TJzIuwWgRvdDLc3TAKJ9wLMfuwdVQzpCn
	 hZNnqP2QHxBLJ8J6drc8oKFbcUk/+VzmBqYxBAZcmyLYzHNy507SRZIReF689RhHJug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4v0U3OR;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45413606A327
	for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45413606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4v0U3OR
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92123971d1bso19049796d6.1
        for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 10:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444430; x=1798049230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nuwhDyqtZYOi9gjZvxY0IWTmPwAHoo5Si8Iy5yFQZrE=;
        b=z4v0U3ORQUchEkgN2aCq2AYnIs4oX/Sy5xeRFZFym0Ef5RkDStC76Zk3MpFK3eU+Yw
         BNEduekQlPV3vjv0F2LR7Z729azuI5dx7IdE+biRZvKxAquh+Oj9894BkQxvWmIfhpoh
         U5ZS+QKNzPuUjO4iuhpx7a0FGI8ZGpAv5WCdjnsHlTCc+fDe3ZCoH8kPtysFK3bPkqRA
         Pjj0zW5OvX/vNkCluEQ2LOEdtzbRG8t+SAjRBuDW0rEH+DWYCMFvgdysH9zPo8ssyslV
         hYsLn2t1moLQQT/UWdxoNJ96Qz0xdY3zRTVK3dGJLxqre8yTQzgpdDPuQWpNsll65PvZ
         XYjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444430; x=1798049230;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nuwhDyqtZYOi9gjZvxY0IWTmPwAHoo5Si8Iy5yFQZrE=;
        b=AdTnOCHVMYVGbXUcNAcorEY1de0d84hG0rS2NUBZzJhOjDN8+Q9K85WRS5+J+I5lOb
         dpsX+ZRqSTk5CJYpNc2vUwJZ9I0fJ/sFMnLxIeaNK68zxvwOVZxlBckqAhzkz+/yE7Xa
         QgsOUjdijf+mtlRHm+5MZa+mRvqUojLNAPPvFOamkypeSX/Rpz0dTQ+oYV+atQ0DBVIO
         5iP2XD5vVGvkGu1agAX5y6gKWfUqDKjeVsTNOkogBlOR/NqG2DRbaLXnA9dVttd5M4YY
         OEx/QqpnXW/ScHpTB8lLAl5XK05PvYaFurDT4RfET8bhAdjsM5wcJKa1fSmoG3j94emM
         /PPw==
X-Gm-Message-State: AB4q+uE3RB/zZWQMh26DdPhr4XkVIGGuB2UGbVHkNXjXGXfKlOb5YeV1
	8FQE6lhf0LN88jZ1tEfEn9wOp0jZRMn8IYIo1ngN9DSOQ16tM4jRtsYp
X-Gm-Gg: AZFdTZfLcaAo/jJXQGKc2wA1d+IG8xmhgU5dF74kM7K64ffmF4NbE9rAnWpcekk5R6Q
	af4/TjitXF6WLo8d25f5LQJqeTwH/Yo4UbM7jO3zjk5Ey1kc+lPN/Fvubp/LMXBDUq4Qfr7oiVS
	fmFnlZg1HoXeXu4ASNBjKacML3t0JggNVhCL6aJQj0v4jXaj3peE8oeAg0wWbGtGmPR+orif2Ke
	wmGb2+QgLYwUiguxtKGub7wggtYiSF8JR+ix4NJ/Blu7BwBIbTLc4AWaA1U7jIvsIcakt6cA5RF
	G1oYvq5bTGKdQw3NnrmcKe5oJDE9QnyqU2y/8uexAg8d9mPPyHR9FkwPpQDNQC5I/Zgn0TT/kMx
	lNUQVUaG2fHbv9t0hcAgNQxfhGnQjJqGScUv/msAMFqd15mSKIkZN9ZqXGYWxAxldGsQE5Dq4uP
	8mQauLwas1fq1uKbvJhN4swUdIauA9hbSm3CkQfb+JTdsydw0e9hEmZrmSh6YyzisZVX2IOWbJK
	QEaMdRgsfZQBhKlYrez2+1Ud5oGvf1GsPUSS0a0YeMmA6mJIZAvTyV+PaeNMtsxL/QfXyuBqBrs
	nTZFEEs9uoJRto3Ms3FsrVDCnx2LKrYiDYsvXCxv1WUwpo9zjnyg3RT8OwK9BGJ7jhSUjV2YGPA
	rn6nFeGbceFArnM0aIGwmicYdIQ==
X-Received: by 2002:ad4:5d6f:0:b0:923:e033:dfc0 with SMTP id 6a1803df08f44-924359a001amr62119436d6.55.1797444430155;
        Wed, 16 Dec 2026 10:07:10 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm23700826d6.5.2026.12.16.10.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:07:09 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Luke Yang <luyang@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: Re: [PATCH 3/8] python-linux-procfs: Ignore and clean build output
Date: Wed, 16 Dec 2026 13:06:47 -0500
Message-ID: <20261216180652.68092-3-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-4-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com> <20261215220604.1322180-4-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 17:05:59 -0500, Luke Yang wrote:
> python-linux-procfs: Ignore and clean build output

Signed-off-by: John Kacur <jkacur@redhat.com>
