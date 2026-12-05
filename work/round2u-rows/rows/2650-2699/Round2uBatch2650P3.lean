import Round2uBatch2650Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2650G144 : Budget r2650Packed 2650 r2650Den 2304 16 1 := by decide +kernel
private theorem r2650G145 : Budget r2650Packed 2650 r2650Den 2320 16 1 := by decide +kernel
private theorem r2650G146 : Budget r2650Packed 2650 r2650Den 2336 16 1 := by decide +kernel
private theorem r2650G147 : Budget r2650Packed 2650 r2650Den 2352 16 1 := by decide +kernel
private theorem r2650G148 : Budget r2650Packed 2650 r2650Den 2368 16 2 := by decide +kernel
private theorem r2650G149 : Budget r2650Packed 2650 r2650Den 2384 16 123 := by decide +kernel
private theorem r2650G150 : Budget r2650Packed 2650 r2650Den 2400 16 70 := by decide +kernel
private theorem r2650G151 : Budget r2650Packed 2650 r2650Den 2416 16 69 := by decide +kernel
private theorem r2650G152 : Budget r2650Packed 2650 r2650Den 2432 16 54 := by decide +kernel
private theorem r2650G153 : Budget r2650Packed 2650 r2650Den 2448 16 83 := by decide +kernel
private theorem r2650G154 : Budget r2650Packed 2650 r2650Den 2464 16 76 := by decide +kernel
private theorem r2650G155 : Budget r2650Packed 2650 r2650Den 2480 16 41 := by decide +kernel
private theorem r2650G156 : Budget r2650Packed 2650 r2650Den 2496 16 52 := by decide +kernel
private theorem r2650G157 : Budget r2650Packed 2650 r2650Den 2512 16 60 := by decide +kernel
private theorem r2650G158 : Budget r2650Packed 2650 r2650Den 2528 16 90 := by decide +kernel
private theorem r2650G159 : Budget r2650Packed 2650 r2650Den 2544 16 67 := by decide +kernel
private theorem r2650G160 : Budget r2650Packed 2650 r2650Den 2560 16 96 := by decide +kernel
private theorem r2650G161 : Budget r2650Packed 2650 r2650Den 2576 16 115 := by decide +kernel
private theorem r2650G162 : Budget r2650Packed 2650 r2650Den 2592 16 163 := by decide +kernel
private theorem r2650G163 : Budget r2650Packed 2650 r2650Den 2608 16 187 := by decide +kernel
private theorem r2650G164 : Budget r2650Packed 2650 r2650Den 2624 16 266 := by decide +kernel
private theorem r2650G165 : Budget r2650Packed 2650 r2650Den 2640 16 438 := by decide +kernel
private theorem r2650G166 : Budget r2650Packed 2650 r2650Den 2656 16 638 := by decide +kernel
private theorem r2650G167 : Budget r2650Packed 2650 r2650Den 2672 16 305 := by decide +kernel
private theorem r2650G168 : Budget r2650Packed 2650 r2650Den 2688 16 12 := by decide +kernel
private theorem r2650G169 : Budget r2650Packed 2650 r2650Den 2704 4 0 := by decide +kernel
private theorem r2650S2304N32 : Budget r2650Packed 2650 r2650Den 2304 32 2 := @join r2650Packed 2650 r2650Den 2304 16 16 1 1 r2650G144 r2650G145
private theorem r2650S2336N32 : Budget r2650Packed 2650 r2650Den 2336 32 2 := @join r2650Packed 2650 r2650Den 2336 16 16 1 1 r2650G146 r2650G147
private theorem r2650S2368N32 : Budget r2650Packed 2650 r2650Den 2368 32 125 := @join r2650Packed 2650 r2650Den 2368 16 16 2 123 r2650G148 r2650G149
private theorem r2650S2400N32 : Budget r2650Packed 2650 r2650Den 2400 32 139 := @join r2650Packed 2650 r2650Den 2400 16 16 70 69 r2650G150 r2650G151
private theorem r2650S2432N32 : Budget r2650Packed 2650 r2650Den 2432 32 137 := @join r2650Packed 2650 r2650Den 2432 16 16 54 83 r2650G152 r2650G153
private theorem r2650S2464N32 : Budget r2650Packed 2650 r2650Den 2464 32 117 := @join r2650Packed 2650 r2650Den 2464 16 16 76 41 r2650G154 r2650G155
private theorem r2650S2496N32 : Budget r2650Packed 2650 r2650Den 2496 32 112 := @join r2650Packed 2650 r2650Den 2496 16 16 52 60 r2650G156 r2650G157
private theorem r2650S2528N32 : Budget r2650Packed 2650 r2650Den 2528 32 157 := @join r2650Packed 2650 r2650Den 2528 16 16 90 67 r2650G158 r2650G159
private theorem r2650S2560N32 : Budget r2650Packed 2650 r2650Den 2560 32 211 := @join r2650Packed 2650 r2650Den 2560 16 16 96 115 r2650G160 r2650G161
private theorem r2650S2592N32 : Budget r2650Packed 2650 r2650Den 2592 32 350 := @join r2650Packed 2650 r2650Den 2592 16 16 163 187 r2650G162 r2650G163
private theorem r2650S2624N32 : Budget r2650Packed 2650 r2650Den 2624 32 704 := @join r2650Packed 2650 r2650Den 2624 16 16 266 438 r2650G164 r2650G165
private theorem r2650S2656N32 : Budget r2650Packed 2650 r2650Den 2656 32 943 := @join r2650Packed 2650 r2650Den 2656 16 16 638 305 r2650G166 r2650G167
private theorem r2650S2688N20 : Budget r2650Packed 2650 r2650Den 2688 20 12 := @join r2650Packed 2650 r2650Den 2688 16 4 12 0 r2650G168 r2650G169
private theorem r2650S2304N64 : Budget r2650Packed 2650 r2650Den 2304 64 4 := @join r2650Packed 2650 r2650Den 2304 32 32 2 2 r2650S2304N32 r2650S2336N32
private theorem r2650S2368N64 : Budget r2650Packed 2650 r2650Den 2368 64 264 := @join r2650Packed 2650 r2650Den 2368 32 32 125 139 r2650S2368N32 r2650S2400N32
private theorem r2650S2432N64 : Budget r2650Packed 2650 r2650Den 2432 64 254 := @join r2650Packed 2650 r2650Den 2432 32 32 137 117 r2650S2432N32 r2650S2464N32
private theorem r2650S2496N64 : Budget r2650Packed 2650 r2650Den 2496 64 269 := @join r2650Packed 2650 r2650Den 2496 32 32 112 157 r2650S2496N32 r2650S2528N32
private theorem r2650S2560N64 : Budget r2650Packed 2650 r2650Den 2560 64 561 := @join r2650Packed 2650 r2650Den 2560 32 32 211 350 r2650S2560N32 r2650S2592N32
private theorem r2650S2624N64 : Budget r2650Packed 2650 r2650Den 2624 64 1647 := @join r2650Packed 2650 r2650Den 2624 32 32 704 943 r2650S2624N32 r2650S2656N32
private theorem r2650S2304N128 : Budget r2650Packed 2650 r2650Den 2304 128 268 := @join r2650Packed 2650 r2650Den 2304 64 64 4 264 r2650S2304N64 r2650S2368N64
private theorem r2650S2432N128 : Budget r2650Packed 2650 r2650Den 2432 128 523 := @join r2650Packed 2650 r2650Den 2432 64 64 254 269 r2650S2432N64 r2650S2496N64
private theorem r2650S2560N128 : Budget r2650Packed 2650 r2650Den 2560 128 2208 := @join r2650Packed 2650 r2650Den 2560 64 64 561 1647 r2650S2560N64 r2650S2624N64
private theorem r2650S2304N256 : Budget r2650Packed 2650 r2650Den 2304 256 791 := @join r2650Packed 2650 r2650Den 2304 128 128 268 523 r2650S2304N128 r2650S2432N128
private theorem r2650S2560N148 : Budget r2650Packed 2650 r2650Den 2560 148 2220 := @join r2650Packed 2650 r2650Den 2560 128 20 2208 12 r2650S2560N128 r2650S2688N20
private theorem r2650S2304N404 : Budget r2650Packed 2650 r2650Den 2304 404 3011 := @join r2650Packed 2650 r2650Den 2304 256 148 791 2220 r2650S2304N256 r2650S2560N148
theorem r2650Part3 : Budget r2650Packed 2650 r2650Den 2304 404 3011 := r2650S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
