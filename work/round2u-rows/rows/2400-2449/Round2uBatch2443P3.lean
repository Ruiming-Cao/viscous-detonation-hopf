import Round2uBatch2443Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2443G144 : Budget r2443Packed 2443 r2443Den 2304 16 1 := by decide +kernel
private theorem r2443G145 : Budget r2443Packed 2443 r2443Den 2320 16 1 := by decide +kernel
private theorem r2443G146 : Budget r2443Packed 2443 r2443Den 2336 16 1 := by decide +kernel
private theorem r2443G147 : Budget r2443Packed 2443 r2443Den 2352 16 1 := by decide +kernel
private theorem r2443G148 : Budget r2443Packed 2443 r2443Den 2368 16 1 := by decide +kernel
private theorem r2443G149 : Budget r2443Packed 2443 r2443Den 2384 16 45 := by decide +kernel
private theorem r2443G150 : Budget r2443Packed 2443 r2443Den 2400 16 37 := by decide +kernel
private theorem r2443G151 : Budget r2443Packed 2443 r2443Den 2416 16 49 := by decide +kernel
private theorem r2443G152 : Budget r2443Packed 2443 r2443Den 2432 16 59 := by decide +kernel
private theorem r2443G153 : Budget r2443Packed 2443 r2443Den 2448 16 26 := by decide +kernel
private theorem r2443G154 : Budget r2443Packed 2443 r2443Den 2464 16 18 := by decide +kernel
private theorem r2443G155 : Budget r2443Packed 2443 r2443Den 2480 16 20 := by decide +kernel
private theorem r2443G156 : Budget r2443Packed 2443 r2443Den 2496 16 12 := by decide +kernel
private theorem r2443G157 : Budget r2443Packed 2443 r2443Den 2512 16 36 := by decide +kernel
private theorem r2443G158 : Budget r2443Packed 2443 r2443Den 2528 16 18 := by decide +kernel
private theorem r2443G159 : Budget r2443Packed 2443 r2443Den 2544 16 37 := by decide +kernel
private theorem r2443G160 : Budget r2443Packed 2443 r2443Den 2560 16 81 := by decide +kernel
private theorem r2443G161 : Budget r2443Packed 2443 r2443Den 2576 16 47 := by decide +kernel
private theorem r2443G162 : Budget r2443Packed 2443 r2443Den 2592 16 94 := by decide +kernel
private theorem r2443G163 : Budget r2443Packed 2443 r2443Den 2608 16 112 := by decide +kernel
private theorem r2443G164 : Budget r2443Packed 2443 r2443Den 2624 16 83 := by decide +kernel
private theorem r2443G165 : Budget r2443Packed 2443 r2443Den 2640 16 186 := by decide +kernel
private theorem r2443G166 : Budget r2443Packed 2443 r2443Den 2656 16 235 := by decide +kernel
private theorem r2443G167 : Budget r2443Packed 2443 r2443Den 2672 16 193 := by decide +kernel
private theorem r2443G168 : Budget r2443Packed 2443 r2443Den 2688 16 4 := by decide +kernel
private theorem r2443G169 : Budget r2443Packed 2443 r2443Den 2704 4 0 := by decide +kernel
private theorem r2443S2304N32 : Budget r2443Packed 2443 r2443Den 2304 32 2 := @join r2443Packed 2443 r2443Den 2304 16 16 1 1 r2443G144 r2443G145
private theorem r2443S2336N32 : Budget r2443Packed 2443 r2443Den 2336 32 2 := @join r2443Packed 2443 r2443Den 2336 16 16 1 1 r2443G146 r2443G147
private theorem r2443S2368N32 : Budget r2443Packed 2443 r2443Den 2368 32 46 := @join r2443Packed 2443 r2443Den 2368 16 16 1 45 r2443G148 r2443G149
private theorem r2443S2400N32 : Budget r2443Packed 2443 r2443Den 2400 32 86 := @join r2443Packed 2443 r2443Den 2400 16 16 37 49 r2443G150 r2443G151
private theorem r2443S2432N32 : Budget r2443Packed 2443 r2443Den 2432 32 85 := @join r2443Packed 2443 r2443Den 2432 16 16 59 26 r2443G152 r2443G153
private theorem r2443S2464N32 : Budget r2443Packed 2443 r2443Den 2464 32 38 := @join r2443Packed 2443 r2443Den 2464 16 16 18 20 r2443G154 r2443G155
private theorem r2443S2496N32 : Budget r2443Packed 2443 r2443Den 2496 32 48 := @join r2443Packed 2443 r2443Den 2496 16 16 12 36 r2443G156 r2443G157
private theorem r2443S2528N32 : Budget r2443Packed 2443 r2443Den 2528 32 55 := @join r2443Packed 2443 r2443Den 2528 16 16 18 37 r2443G158 r2443G159
private theorem r2443S2560N32 : Budget r2443Packed 2443 r2443Den 2560 32 128 := @join r2443Packed 2443 r2443Den 2560 16 16 81 47 r2443G160 r2443G161
private theorem r2443S2592N32 : Budget r2443Packed 2443 r2443Den 2592 32 206 := @join r2443Packed 2443 r2443Den 2592 16 16 94 112 r2443G162 r2443G163
private theorem r2443S2624N32 : Budget r2443Packed 2443 r2443Den 2624 32 269 := @join r2443Packed 2443 r2443Den 2624 16 16 83 186 r2443G164 r2443G165
private theorem r2443S2656N32 : Budget r2443Packed 2443 r2443Den 2656 32 428 := @join r2443Packed 2443 r2443Den 2656 16 16 235 193 r2443G166 r2443G167
private theorem r2443S2688N20 : Budget r2443Packed 2443 r2443Den 2688 20 4 := @join r2443Packed 2443 r2443Den 2688 16 4 4 0 r2443G168 r2443G169
private theorem r2443S2304N64 : Budget r2443Packed 2443 r2443Den 2304 64 4 := @join r2443Packed 2443 r2443Den 2304 32 32 2 2 r2443S2304N32 r2443S2336N32
private theorem r2443S2368N64 : Budget r2443Packed 2443 r2443Den 2368 64 132 := @join r2443Packed 2443 r2443Den 2368 32 32 46 86 r2443S2368N32 r2443S2400N32
private theorem r2443S2432N64 : Budget r2443Packed 2443 r2443Den 2432 64 123 := @join r2443Packed 2443 r2443Den 2432 32 32 85 38 r2443S2432N32 r2443S2464N32
private theorem r2443S2496N64 : Budget r2443Packed 2443 r2443Den 2496 64 103 := @join r2443Packed 2443 r2443Den 2496 32 32 48 55 r2443S2496N32 r2443S2528N32
private theorem r2443S2560N64 : Budget r2443Packed 2443 r2443Den 2560 64 334 := @join r2443Packed 2443 r2443Den 2560 32 32 128 206 r2443S2560N32 r2443S2592N32
private theorem r2443S2624N64 : Budget r2443Packed 2443 r2443Den 2624 64 697 := @join r2443Packed 2443 r2443Den 2624 32 32 269 428 r2443S2624N32 r2443S2656N32
private theorem r2443S2304N128 : Budget r2443Packed 2443 r2443Den 2304 128 136 := @join r2443Packed 2443 r2443Den 2304 64 64 4 132 r2443S2304N64 r2443S2368N64
private theorem r2443S2432N128 : Budget r2443Packed 2443 r2443Den 2432 128 226 := @join r2443Packed 2443 r2443Den 2432 64 64 123 103 r2443S2432N64 r2443S2496N64
private theorem r2443S2560N128 : Budget r2443Packed 2443 r2443Den 2560 128 1031 := @join r2443Packed 2443 r2443Den 2560 64 64 334 697 r2443S2560N64 r2443S2624N64
private theorem r2443S2304N256 : Budget r2443Packed 2443 r2443Den 2304 256 362 := @join r2443Packed 2443 r2443Den 2304 128 128 136 226 r2443S2304N128 r2443S2432N128
private theorem r2443S2560N148 : Budget r2443Packed 2443 r2443Den 2560 148 1035 := @join r2443Packed 2443 r2443Den 2560 128 20 1031 4 r2443S2560N128 r2443S2688N20
private theorem r2443S2304N404 : Budget r2443Packed 2443 r2443Den 2304 404 1397 := @join r2443Packed 2443 r2443Den 2304 256 148 362 1035 r2443S2304N256 r2443S2560N148
theorem r2443Part3 : Budget r2443Packed 2443 r2443Den 2304 404 1397 := r2443S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
